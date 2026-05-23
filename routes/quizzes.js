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

// GET /api/quizzes/:lessonId - Fetch quiz questions (without answers/explanations for security)
router.get('/:lessonId', authMiddleware, (req, res) => {
  try {
    const lessonId = req.params.id || req.params.lessonId;
    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';
    const questionsQuery = lang === 'ru'
      ? 'SELECT id, question_ru AS question, options_ru AS options FROM quiz_questions WHERE lesson_id = ?'
      : 'SELECT id, question, options FROM quiz_questions WHERE lesson_id = ?';
    const questions = db.prepare(questionsQuery).all(lessonId);
    
    // Parse options (stored as JSON string)
    const formattedQuestions = questions.map(q => ({
      id: q.id,
      question: q.question,
      options: JSON.parse(q.options)
    }));

    res.json({
      success: true,
      data: formattedQuestions
    });
  } catch (err) {
    console.error('Fetch quiz error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch quiz questions.'
    });
  }
});

// POST /api/quizzes/:lessonId/submit - Grade quiz, save attempt, award XP/achievements, return results
router.post('/:lessonId/submit', authMiddleware, (req, res) => {
  try {
    const lessonId = req.params.lessonId;
    const userId = req.user.id;
    const { answers } = req.body; // Expects array of { questionId, selectedIndex }

    if (!Array.isArray(answers)) {
      return res.status(400).json({
        success: false,
        error: 'Invalid request format. "answers" must be an array of submissions.'
      });
    }

    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';
    const dbQuestionsQuery = lang === 'ru'
      ? 'SELECT id, correct_option_index, explanation_ru AS explanation FROM quiz_questions WHERE lesson_id = ?'
      : 'SELECT id, correct_option_index, explanation FROM quiz_questions WHERE lesson_id = ?';
    const dbQuestions = db.prepare(dbQuestionsQuery).all(lessonId);
    if (dbQuestions.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'No quiz found for this lesson.'
      });
    }

    let correctCount = 0;
    const feedback = {};

    dbQuestions.forEach(q => {
      const submission = answers.find(a => a.questionId === q.id);
      const isCorrect = submission && submission.selectedIndex === q.correct_option_index;
      
      if (isCorrect) {
        correctCount++;
      }

      feedback[q.id] = {
        correctIndex: q.correct_option_index,
        isCorrect: isCorrect,
        explanation: q.explanation
      };
    });

    const totalQuestions = dbQuestions.length;
    const score = Math.round((correctCount / totalQuestions) * 100);
    const passed = score >= 70; // 70% threshold

    // Save attempt
    db.prepare(`
      INSERT INTO quiz_attempts (user_id, lesson_id, score, passed)
      VALUES (?, ?, ?, ?)
    `).run(userId, lessonId, score, passed ? 1 : 0);

    // XP & Achievements updates
    let xpGained = 0;
    let newXp = null;
    let newLevel = null;
    const unlockedAchievements = [];

    // Award +25 XP if passed AND it's their FIRST passing attempt for this quiz to prevent farming
    if (passed) {
      const previousPasses = db.prepare(`
        SELECT COUNT(*) as count 
        FROM quiz_attempts 
        WHERE user_id = ? AND lesson_id = ? AND passed = 1 AND id != last_insert_rowid()
      `).get(userId, lessonId).count;

      if (previousPasses === 0) {
        xpGained = 25;
        const user = db.prepare('SELECT xp FROM users WHERE id = ?').get(userId);
        newXp = user.xp + xpGained;
        newLevel = determineLevel(newXp);
        
        db.prepare('UPDATE users SET xp = ?, level = ? WHERE id = ?').run(newXp, newLevel, userId);

        // Check if "Quiz Master" is unlocked: Pass 5 quizzes with 100% score
        const perfectQuizzes = db.prepare(`
          SELECT COUNT(DISTINCT lesson_id) as count
          FROM quiz_attempts
          WHERE user_id = ? AND score = 100
        `).get(userId).count;

        if (perfectQuizzes >= 5) {
          db.prepare('INSERT OR IGNORE INTO user_achievements (user_id, achievement_id) VALUES (?, ?)').run(userId, 3);
          const achQuery = lang === 'ru'
            ? 'SELECT id, name_ru AS name, description_ru AS description FROM achievements WHERE id = ?'
            : 'SELECT id, name, description FROM achievements WHERE id = ?';
          const ach = db.prepare(achQuery).get(3);
          unlockedAchievements.push(ach);
        }
      }
    }

    res.json({
      success: true,
      data: {
        score,
        passed,
        correct_count: correctCount,
        total_questions: totalQuestions,
        feedback,
        xp_gained: xpGained,
        new_xp: newXp,
        new_level: newLevel,
        unlocked_achievements: unlockedAchievements
      }
    });

  } catch (err) {
    console.error('Submit quiz error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to submit quiz.'
    });
  }
});

module.exports = router;
