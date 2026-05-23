const express = require('express');
const cors = require('cors');
const path = require('path');
const dotenv = require('dotenv');

// Load environment variables
dotenv.config();

// Initialize DB (auto-runs schema & seed if empty)
const db = require('./db');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Serve static files from the frontend build
app.use(express.static(path.join(__dirname, 'public')));

// Import Routes
const authRouter = require('./routes/auth');
const coursesRouter = require('./routes/courses');
const lessonsRouter = require('./routes/lessons');
const quizzesRouter = require('./routes/quizzes');
const usersRouter = require('./routes/users');

// Mount API Routes
app.use('/api/auth', authRouter);
app.use('/api/courses', coursesRouter);
app.use('/api/lessons', lessonsRouter);
app.use('/api/quizzes', quizzesRouter);
app.use('/api/users', usersRouter);

// For SPA routing: fallback to index.html for any non-API routes
app.get('/{*splat}', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({
    success: false,
    error: 'Internal Server Error'
  });
});

// Start Server
app.listen(PORT, () => {
  console.log(`LMS Server running on http://localhost:${PORT}`);
});
