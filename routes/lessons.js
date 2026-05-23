const express = require('express');
const router = express.Router();
const db = require('../db');
const authMiddleware = require('../middleware/auth');

const determineLevel = (xp) => {
  if (xp >= 1500) return 'Legend';
  if (xp >= 701) return 'Master';
  if (xp >= 301) return 'Scholar';
  if (xp >= 101) return 'Apprentice';
  return 'Beginner';
};

// GET /api/lessons/:id - content + notes + completion state
router.get('/:id', authMiddleware, (req, res) => {
  try {
    const lessonId = req.params.id;
    const userId = req.user.id;
    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';

    // Get lesson details and parent module/course
    const lessonQuery = lang === 'ru'
      ? `SELECT l.id, l.module_id, l.title_ru AS title, l.order_index, l.content_ru AS content, l.duration_minutes, m.course_id 
         FROM lessons l
         JOIN modules m ON l.module_id = m.id
         WHERE l.id = ?`
      : `SELECT l.id, l.module_id, l.title, l.order_index, l.content, l.duration_minutes, m.course_id 
         FROM lessons l
         JOIN modules m ON l.module_id = m.id
         WHERE l.id = ?`;
    const lesson = db.prepare(lessonQuery).get(lessonId);

    if (!lesson) {
      return res.status(404).json({
        success: false,
        error: 'Lesson not found.'
      });
    }

    // Get next and previous lesson IDs in the course
    const allLessons = db.prepare(`
      SELECT l.id 
      FROM lessons l
      JOIN modules m ON l.module_id = m.id
      WHERE m.course_id = ?
      ORDER BY m.order_index ASC, l.order_index ASC
    `).all(lesson.course_id);

    const currentIndex = allLessons.findIndex(l => l.id === parseInt(lessonId));
    const prevLessonId = currentIndex > 0 ? allLessons[currentIndex - 1].id : null;
    const nextLessonId = currentIndex < allLessons.length - 1 ? allLessons[currentIndex + 1].id : null;

    // Get notes
    const note = db.prepare('SELECT content FROM notes WHERE user_id = ? AND lesson_id = ?').get(userId, lessonId);

    // Get completion status
    const progress = db.prepare('SELECT completed_at FROM progress WHERE user_id = ? AND lesson_id = ?').get(userId, lessonId);

    res.json({
      success: true,
      data: {
        ...lesson,
        completed: !!progress,
        completed_at: progress ? progress.completed_at : null,
        note: note ? note.content : '',
        prev_lesson_id: prevLessonId,
        next_lesson_id: nextLessonId
      }
    });
  } catch (err) {
    console.error('Fetch lesson error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch lesson.'
    });
  }
});

// POST /api/lessons/:id/complete - mark done, award XP, update streak, check achievements
router.post('/:id/complete', authMiddleware, (req, res) => {
  try {
    const lessonId = req.params.id;
    const userId = req.user.id;

    // Validate lesson existence
    const lesson = db.prepare(`
      SELECT l.*, m.course_id 
      FROM lessons l
      JOIN modules m ON l.module_id = m.id
      WHERE l.id = ?
    `).get(lessonId);

    if (!lesson) {
      return res.status(404).json({
        success: false,
        error: 'Lesson not found.'
      });
    }

    // Check if already completed
    const existingProgress = db.prepare('SELECT id FROM progress WHERE user_id = ? AND lesson_id = ?').get(userId, lessonId);
    
    if (existingProgress) {
      return res.json({
        success: true,
        data: {
          already_completed: true,
          xp_gained: 0,
          unlocked_achievements: []
        }
      });
    }

    // 1. Mark completed in DB
    db.prepare('INSERT INTO progress (user_id, lesson_id) VALUES (?, ?)').run(userId, lessonId);

    // 2. Fetch User to adjust XP / Level / Streak
    const user = db.prepare('SELECT xp, current_streak, last_activity FROM users WHERE id = ?').get(userId);

    // XP gained: 10 XP for lesson completion
    const xpGained = 10;
    const newXp = user.xp + xpGained;
    const newLevel = determineLevel(newXp);

    // Update streak based on time since last activity
    const now = new Date();
    const lastAct = new Date(user.last_activity);
    const diffHours = (now - lastAct) / (1000 * 60 * 60);
    
    let newStreak = user.current_streak;
    if (diffHours >= 24 && diffHours < 48) {
      newStreak += 1;
    } else if (diffHours >= 48) {
      newStreak = 1;
    } else if (newStreak === 0) {
      newStreak = 1;
    }

    // Save user state
    db.prepare(`
      UPDATE users 
      SET xp = ?, level = ?, current_streak = ?, last_activity = CURRENT_TIMESTAMP 
      WHERE id = ?
    `).run(newXp, newLevel, newStreak, userId);

    // 3. Evaluate Achievements
    const unlockedAchievements = [];
    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';

    // Helper: Unlock achievement function
    const unlock = (achievementId) => {
      try {
        db.prepare('INSERT OR IGNORE INTO user_achievements (user_id, achievement_id) VALUES (?, ?)').run(userId, achievementId);
        const achQuery = lang === 'ru'
          ? 'SELECT id, name_ru AS name, description_ru AS description FROM achievements WHERE id = ?'
          : 'SELECT id, name, description FROM achievements WHERE id = ?';
        const ach = db.prepare(achQuery).get(achievementId);
        unlockedAchievements.push(ach);
      } catch (e) {
        console.error('Error unlocking achievement:', e);
      }
    };

    // Achievement 1: First Lesson (id 1)
    const totalCompleted = db.prepare('SELECT COUNT(*) as count FROM progress WHERE user_id = ?').get(userId).count;
    if (totalCompleted === 1) {
      unlock(1);
    }

    // Achievement 2: Week Streak (id 2)
    if (newStreak >= 7) {
      unlock(2);
    }

    // Achievement 4: Course Graduate (id 4)
    // Check if user completed all lessons in this course
    const courseLessons = db.prepare(`
      SELECT l.id 
      FROM lessons l
      JOIN modules m ON l.module_id = m.id
      WHERE m.course_id = ?
    `).all(lesson.course_id);

    const completedCourseLessons = db.prepare(`
      SELECT p.lesson_id 
      FROM progress p
      JOIN lessons l ON p.lesson_id = l.id
      JOIN modules m ON l.module_id = m.id
      WHERE m.course_id = ? AND p.user_id = ?
    `).all(lesson.course_id, userId);

    if (courseLessons.length > 0 && completedCourseLessons.length === courseLessons.length) {
      // Award extra 50 XP for course completion
      const bonusXp = 50;
      const courseGradXp = newXp + bonusXp;
      const courseGradLevel = determineLevel(courseGradXp);
      db.prepare('UPDATE users SET xp = ?, level = ? WHERE id = ?').run(courseGradXp, courseGradLevel, userId);
      
      unlock(4);
    }

    res.json({
      success: true,
      data: {
        already_completed: false,
        xp_gained: xpGained,
        new_xp: newXp,
        new_level: newLevel,
        new_streak: newStreak,
        unlocked_achievements: unlockedAchievements
      }
    });

  } catch (err) {
    console.error('Complete lesson error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to complete lesson.'
    });
  }
});

// POST /api/lessons/:id/notes - save note
router.post('/:id/notes', authMiddleware, (req, res) => {
  try {
    const lessonId = req.params.id;
    const userId = req.user.id;
    const { content } = req.body;

    // Check lesson existence
    const lessonExists = db.prepare('SELECT id FROM lessons WHERE id = ?').get(lessonId);
    if (!lessonExists) {
      return res.status(404).json({
        success: false,
        error: 'Lesson not found.'
      });
    }

    // Insert or replace note
    db.prepare(`
      INSERT INTO notes (user_id, lesson_id, content, updated_at)
      VALUES (?, ?, ?, CURRENT_TIMESTAMP)
      ON CONFLICT(user_id, lesson_id) 
      DO UPDATE SET content = excluded.content, updated_at = CURRENT_TIMESTAMP
    `).run(userId, lessonId, content || '');

    res.json({
      success: true,
      data: {
        lesson_id: lessonId,
        content: content || ''
      }
    });
  } catch (err) {
    console.error('Save note error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to save note.'
    });
  }
});

module.exports = router;
