const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const db = require('../db');
const authMiddleware = require('../middleware/auth');

const JWT_SECRET = process.env.JWT_SECRET || 'lms-super-secret-key-12345';

// POST /api/auth/register
router.post('/register', (req, res) => {
  try {
    const { email, password, name } = req.body;

    if (!email || !password || !name) {
      return res.status(400).json({
        success: false,
        error: 'Please provide email, password, and name.'
      });
    }

    // Check if user already exists
    const existingUser = db.prepare('SELECT id FROM users WHERE email = ?').get(email);
    if (existingUser) {
      return res.status(400).json({
        success: false,
        error: 'Email is already registered.'
      });
    }

    // Hash password
    const salt = bcrypt.genSaltSync(10);
    const passwordHash = bcrypt.hashSync(password, salt);

    // Insert user
    const info = db.prepare(`
      INSERT INTO users (email, password_hash, name, role, xp, level, current_streak, last_activity)
      VALUES (?, ?, ?, 'student', 0, 'Beginner', 0, datetime('now'))
    `).run(email, passwordHash, name);

    const userId = info.lastInsertRowid;

    // Create token
    const token = jwt.sign(
      { id: userId, email, name, role: 'student' },
      JWT_SECRET,
      { expiresIn: '24h' }
    );

    res.status(201).json({
      success: true,
      data: {
        token,
        user: { id: userId, email, name, role: 'student', xp: 0, level: 'Beginner', current_streak: 0 }
      }
    });
  } catch (err) {
    console.error('Registration error:', err);
    res.status(500).json({
      success: false,
      error: 'Internal server error during registration.'
    });
  }
});

// POST /api/auth/login
router.post('/login', (req, res) => {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
      return res.status(400).json({
        success: false,
        error: 'Please provide email and password.'
      });
    }

    const user = db.prepare('SELECT * FROM users WHERE email = ?').get(email);
    if (!user) {
      return res.status(401).json({
        success: false,
        error: 'Invalid email or password.'
      });
    }

    const isMatch = bcrypt.compareSync(password, user.password_hash);
    if (!isMatch) {
      return res.status(401).json({
        success: false,
        error: 'Invalid email or password.'
      });
    }

    // Update streak and activity
    const now = new Date();
    const lastActivity = new Date(user.last_activity);
    const diffHours = (now - lastActivity) / (1000 * 60 * 60);

    let newStreak = user.current_streak;
    if (diffHours < 24) {
      // Still active, check if it is a new day to increment or keep
      const lastDay = lastActivity.getUTCDate();
      const currentDay = now.getUTCDate();
      if (lastDay !== currentDay) {
        newStreak = user.current_streak + 1;
      }
    } else if (diffHours < 48) {
      // Streak continues
      newStreak = user.current_streak + 1;
    } else {
      // Reset streak
      newStreak = 1;
    }

    // If streak is 0, start with 1 on first active day
    if (newStreak === 0) newStreak = 1;

    db.prepare(`
      UPDATE users 
      SET current_streak = ?, last_activity = CURRENT_TIMESTAMP 
      WHERE id = ?
    `).run(newStreak, user.id);

    // Create token
    const token = jwt.sign(
      { id: user.id, email: user.email, name: user.name, role: user.role },
      JWT_SECRET,
      { expiresIn: '24h' }
    );

    res.json({
      success: true,
      data: {
        token,
        user: {
          id: user.id,
          email: user.email,
          name: user.name,
          role: user.role,
          xp: user.xp,
          level: user.level,
          current_streak: newStreak
        }
      }
    });
  } catch (err) {
    console.error('Login error:', err);
    res.status(500).json({
      success: false,
      error: 'Internal server error during login.'
    });
  }
});

// GET /api/auth/me
router.get('/me', authMiddleware, (req, res) => {
  try {
    const user = db.prepare('SELECT id, email, name, role, xp, level, current_streak, last_activity FROM users WHERE id = ?').get(req.user.id);
    if (!user) {
      return res.status(404).json({
        success: false,
        error: 'User not found.'
      });
    }

    res.json({
      success: true,
      data: user
    });
  } catch (err) {
    console.error('Auth check error:', err);
    res.status(500).json({
      success: false,
      error: 'Internal server error.'
    });
  }
});

module.exports = router;
