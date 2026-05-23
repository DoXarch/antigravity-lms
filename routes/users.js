const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const db = require('../db');
const authMiddleware = require('../middleware/auth');

// GET /api/users/me/stats - XP, level, badges, streak, heatmap, trend
router.get('/me/stats', authMiddleware, (req, res) => {
  try {
    const userId = req.user.id;

    // Get basic stats
    const user = db.prepare('SELECT xp, level, current_streak FROM users WHERE id = ?').get(userId);
    if (!user) {
      return res.status(404).json({
        success: false,
        error: 'User not found.'
      });
    }

    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';

    // Get badges (unlocked achievements)
    const badgesQuery = lang === 'ru'
      ? `SELECT a.id, a.name_ru AS name, a.description_ru AS description, a.icon, ua.unlocked_at
         FROM user_achievements ua
         JOIN achievements a ON ua.achievement_id = a.id
         WHERE ua.user_id = ?
         ORDER BY ua.unlocked_at DESC`
      : `SELECT a.id, a.name, a.description, a.icon, ua.unlocked_at
         FROM user_achievements ua
         JOIN achievements a ON ua.achievement_id = a.id
         WHERE ua.user_id = ?
         ORDER BY ua.unlocked_at DESC`;
    const badges = db.prepare(badgesQuery).all(userId);

    // Get notes count
    const notesCount = db.prepare('SELECT COUNT(*) as count FROM notes WHERE user_id = ?').get(userId).count;

    // Get study sessions heatmap data (lesson completions + quiz attempts)
    const completions = db.prepare(`
      SELECT date(completed_at) as date, COUNT(*) as count
      FROM progress
      WHERE user_id = ?
      GROUP BY date(completed_at)
    `).all(userId);

    const quizAttempts = db.prepare(`
      SELECT date(attempted_at) as date, COUNT(*) as count
      FROM quiz_attempts
      WHERE user_id = ?
      GROUP BY date(attempted_at)
    `).all(userId);

    // Merge into a daily activity map
    const heatmap = {};
    completions.forEach(c => {
      heatmap[c.date] = (heatmap[c.date] || 0) + c.count;
    });
    quizAttempts.forEach(q => {
      heatmap[q.date] = (heatmap[q.date] || 0) + q.count;
    });

    // Generate XP trend chart data for the last 30 days
    // We'll query progress and quiz attempts in the last 30 days to build XP timeline
    const recentProgress = db.prepare(`
      SELECT date(completed_at) as date, COUNT(*) * 10 as xp
      FROM progress
      WHERE user_id = ? AND completed_at >= datetime('now', '-30 days')
      GROUP BY date(completed_at)
    `).all(userId);

    const recentQuizzes = db.prepare(`
      SELECT date(attempted_at) as date, COUNT(*) * 25 as xp
      FROM quiz_attempts
      WHERE user_id = ? AND passed = 1 AND attempted_at >= datetime('now', '-30 days')
      GROUP BY date(attempted_at)
    `).all(userId);

    // Let's combine them by date
    const xpByDate = {};
    
    // Fill the last 30 days with 0s initially
    for (let i = 29; i >= 0; i--) {
      const d = new Date();
      d.setDate(d.getDate() - i);
      const dateStr = d.toISOString().split('T')[0];
      xpByDate[dateStr] = 0;
    }

    recentProgress.forEach(p => {
      if (xpByDate[p.date] !== undefined) {
        xpByDate[p.date] += p.xp;
      }
    });

    recentQuizzes.forEach(q => {
      if (xpByDate[q.date] !== undefined) {
        xpByDate[q.date] += q.xp;
      }
    });

    // Make cumulative
    const chartLabels = Object.keys(xpByDate);
    const dailyXpEarned = Object.values(xpByDate);
    
    // Cumulative XP trend
    const cumulativeXp = [];
    let runningTotal = user.xp - dailyXpEarned.reduce((a, b) => a + b, 0); // start before the 30-day window
    if (runningTotal < 0) runningTotal = 0;

    dailyXpEarned.forEach(xp => {
      runningTotal += xp;
      cumulativeXp.push(runningTotal);
    });

    // Also fetch notes history for the profile view
    const notesQuery = lang === 'ru'
      ? `SELECT n.content, n.updated_at, l.title_ru as lesson_title, l.id as lesson_id
         FROM notes n
         JOIN lessons l ON n.lesson_id = l.id
         WHERE n.user_id = ? AND n.content != ''
         ORDER BY n.updated_at DESC`
      : `SELECT n.content, n.updated_at, l.title as lesson_title, l.id as lesson_id
         FROM notes n
         JOIN lessons l ON n.lesson_id = l.id
         WHERE n.user_id = ? AND n.content != ''
         ORDER BY n.updated_at DESC`;
    const notes = db.prepare(notesQuery).all(userId);

    res.json({
      success: true,
      data: {
        xp: user.xp,
        level: user.level,
        current_streak: user.current_streak,
        notes_count: notesCount,
        badges,
        heatmap,
        notes,
        xp_trend: {
          labels: chartLabels,
          datasets: [
            {
              label: 'XP Gained',
              data: dailyXpEarned
            },
            {
              label: 'Cumulative XP',
              data: cumulativeXp
            }
          ]
        }
      }
    });
  } catch (err) {
    console.error('Fetch stats error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch statistics.'
    });
  }
});

// GET /api/users/leaderboard - Top learners ranking
router.get('/leaderboard', authMiddleware, (req, res) => {
  try {
    const leaderboard = db.prepare(`
      SELECT id, name, xp, level, current_streak 
      FROM users 
      ORDER BY xp DESC 
      LIMIT 10
    `).all();

    res.json({
      success: true,
      data: leaderboard
    });
  } catch (err) {
    console.error('Fetch leaderboard error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch leaderboard.'
    });
  }
});

// PATCH /api/users/me - Update profile settings (name, password)
router.patch('/me', authMiddleware, (req, res) => {
  try {
    const userId = req.user.id;
    const { name, email, password } = req.body;

    if (!name && !email && !password) {
      return res.status(400).json({
        success: false,
        error: 'Nothing to update.'
      });
    }

    let query = 'UPDATE users SET ';
    const params = [];

    if (name) {
      query += 'name = ?, ';
      params.push(name);
    }
    if (email) {
      // Check if email already in use
      const existing = db.prepare('SELECT id FROM users WHERE email = ? AND id != ?').get(email, userId);
      if (existing) {
        return res.status(400).json({
          success: false,
          error: 'Email already in use.'
        });
      }
      query += 'email = ?, ';
      params.push(email);
    }
    if (password) {
      const salt = bcrypt.genSaltSync(10);
      const hash = bcrypt.hashSync(password, salt);
      query += 'password_hash = ?, ';
      params.push(hash);
    }

    // Remove trailing comma and space
    query = query.slice(0, -2);
    query += ' WHERE id = ?';
    params.push(userId);

    db.prepare(query).run(...params);

    res.json({
      success: true,
      message: 'Profile updated successfully.'
    });

  } catch (err) {
    console.error('Update profile error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to update profile.'
    });
  }
});

module.exports = router;
