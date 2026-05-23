const express = require('express');
const router = express.Router();
const db = require('../db');
const authMiddleware = require('../middleware/auth');

// GET /api/courses - List courses with user progress %
router.get('/', authMiddleware, (req, res) => {
  try {
    const userId = req.user.id;
    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';
    const coursesQuery = lang === 'ru' 
      ? 'SELECT id, title_ru AS title, description_ru AS description, category_ru AS category, difficulty_ru AS difficulty, duration_minutes FROM courses'
      : 'SELECT id, title, description, category, difficulty, duration_minutes FROM courses';
    const courses = db.prepare(coursesQuery).all();

    const coursesWithProgress = courses.map(course => {
      // Get all lessons in this course
      const totalLessons = db.prepare(`
        SELECT COUNT(l.id) as count 
        FROM lessons l
        JOIN modules m ON l.module_id = m.id
        WHERE m.course_id = ?
      `).get(course.id).count;

      // Get completed lessons by user in this course
      const completedLessons = db.prepare(`
        SELECT COUNT(p.id) as count
        FROM progress p
        JOIN lessons l ON p.lesson_id = l.id
        JOIN modules m ON l.module_id = m.id
        WHERE m.course_id = ? AND p.user_id = ?
      `).get(course.id, userId).count;

      const progressPercent = totalLessons > 0 ? Math.round((completedLessons / totalLessons) * 100) : 0;

      return {
        ...course,
        total_lessons: totalLessons,
        completed_lessons: completedLessons,
        progress_percent: progressPercent
      };
    });

    res.json({
      success: true,
      data: coursesWithProgress
    });
  } catch (err) {
    console.error('Fetch courses error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch courses.'
    });
  }
});

// GET /api/courses/:id - Full course detail with modules, lessons, and completion states
router.get('/:id', authMiddleware, (req, res) => {
  try {
    const courseId = req.params.id;
    const userId = req.user.id;
    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';

    const courseQuery = lang === 'ru'
      ? 'SELECT id, title_ru AS title, description_ru AS description, category_ru AS category, difficulty_ru AS difficulty, duration_minutes FROM courses WHERE id = ?'
      : 'SELECT id, title, description, category, difficulty, duration_minutes FROM courses WHERE id = ?';
    const course = db.prepare(courseQuery).get(courseId);
    if (!course) {
      return res.status(404).json({
        success: false,
        error: 'Course not found.'
      });
    }

    const modulesQuery = lang === 'ru'
      ? 'SELECT id, course_id, title_ru AS title, order_index FROM modules WHERE course_id = ? ORDER BY order_index ASC'
      : 'SELECT id, course_id, title, order_index FROM modules WHERE course_id = ? ORDER BY order_index ASC';
    const modules = db.prepare(modulesQuery).all(courseId);

    const modulesWithLessons = modules.map(mod => {
      const lessonsQuery = lang === 'ru'
        ? 'SELECT id, title_ru AS title, order_index, duration_minutes FROM lessons WHERE module_id = ? ORDER BY order_index ASC'
        : 'SELECT id, title, order_index, duration_minutes FROM lessons WHERE module_id = ? ORDER BY order_index ASC';
      const lessons = db.prepare(lessonsQuery).all(mod.id);
      
      const lessonsWithStatus = lessons.map(lesson => {
        const isCompleted = db.prepare('SELECT id FROM progress WHERE user_id = ? AND lesson_id = ?').get(userId, lesson.id);
        const hasQuiz = db.prepare('SELECT id FROM quiz_questions WHERE lesson_id = ? LIMIT 1').get(lesson.id);
        
        let quizStatus = null;
        if (hasQuiz) {
          const attempt = db.prepare('SELECT score, passed FROM quiz_attempts WHERE user_id = ? AND lesson_id = ? ORDER BY score DESC LIMIT 1').get(userId, lesson.id);
          quizStatus = attempt ? { score: attempt.score, passed: attempt.passed } : { score: null, passed: false };
        }

        return {
          ...lesson,
          completed: !!isCompleted,
          quiz: quizStatus
        };
      });

      return {
        ...mod,
        lessons: lessonsWithStatus
      };
    });

    res.json({
      success: true,
      data: {
        ...course,
        modules: modulesWithLessons
      }
    });
  } catch (err) {
    console.error('Fetch course details error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch course details.'
    });
  }
});

// GET /api/courses/:id/progress - Detailed progress statistics
router.get('/:id/progress', authMiddleware, (req, res) => {
  try {
    const courseId = req.params.id;
    const userId = req.user.id;
    const lang = req.headers['accept-language']?.startsWith('ru') ? 'ru' : 'en';

    const courseQuery = lang === 'ru'
      ? 'SELECT id, title_ru AS title FROM courses WHERE id = ?'
      : 'SELECT id, title FROM courses WHERE id = ?';
    const course = db.prepare(courseQuery).get(courseId);
    if (!course) {
      return res.status(404).json({
        success: false,
        error: 'Course not found.'
      });
    }

    // Lessons calculations
    const allLessons = db.prepare(`
      SELECT l.id, l.duration_minutes 
      FROM lessons l
      JOIN modules m ON l.module_id = m.id
      WHERE m.course_id = ?
    `).all(courseId);

    const totalLessons = allLessons.length;
    const totalDuration = allLessons.reduce((acc, l) => acc + (l.duration_minutes || 0), 0);

    const completedLessonsData = db.prepare(`
      SELECT l.id, l.duration_minutes
      FROM progress p
      JOIN lessons l ON p.lesson_id = l.id
      JOIN modules m ON l.module_id = m.id
      WHERE m.course_id = ? AND p.user_id = ?
    `).all(courseId, userId);

    const completedLessons = completedLessonsData.length;
    const completedDuration = completedLessonsData.reduce((acc, l) => acc + (l.duration_minutes || 0), 0);

    res.json({
      success: true,
      data: {
        course_id: course.id,
        course_title: course.title,
        total_lessons: totalLessons,
        completed_lessons: completedLessons,
        total_duration_minutes: totalDuration,
        completed_duration_minutes: completedDuration,
        progress_percent: totalLessons > 0 ? Math.round((completedLessons / totalLessons) * 100) : 0
      }
    });
  } catch (err) {
    console.error('Fetch course progress error:', err);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch course progress.'
    });
  }
});

module.exports = router;
