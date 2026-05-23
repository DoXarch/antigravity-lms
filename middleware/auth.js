const jwt = require('jsonwebtoken');

const JWT_SECRET = process.env.JWT_SECRET || 'lms-super-secret-key-12345';

module.exports = (req, res, next) => {
  // Try to get token from Authorization header, query param, or cookies
  let token = req.headers['authorization'];
  if (token && token.startsWith('Bearer ')) {
    token = token.slice(7, token.length).trim();
  } else if (req.query && req.query.token) {
    token = req.query.token;
  } else if (req.cookies && req.cookies.token) {
    token = req.cookies.token;
  }

  if (!token) {
    return res.status(401).json({
      success: false,
      error: 'Access denied. No token provided.'
    });
  }

  try {
    const decoded = jwt.verify(token, JWT_SECRET);
    req.user = decoded;
    next();
  } catch (err) {
    res.status(401).json({
      success: false,
      error: 'Invalid or expired token.'
    });
  }
};
