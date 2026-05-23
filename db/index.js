const Database = require('better-sqlite3');
const fs = require('fs');
const path = require('path');

const dbPath = process.env.DATABASE_PATH || path.join(__dirname, 'lms.db');
const db = new Database(dbPath);

// Enable foreign keys
db.pragma('foreign_keys = ON');

// Check if database is already initialized by looking for the users table
const isInitialized = db.prepare(`
  SELECT name FROM sqlite_master WHERE type='table' AND name='users';
`).get();

if (!isInitialized) {
  console.log('Initializing database...');
  
  const schemaPath = path.join(__dirname, 'schema.sql');
  const schemaSql = fs.readFileSync(schemaPath, 'utf8');
  db.exec(schemaSql);
  
  const seedPath = path.join(__dirname, 'seed.sql');
  if (fs.existsSync(seedPath)) {
    console.log('Seeding database...');
    const seedSql = fs.readFileSync(seedPath, 'utf8');
    db.exec(seedSql);
  } else {
    console.warn('seed.sql not found, skipping seed.');
  }
  
  console.log('Database initialized successfully.');
}

module.exports = db;
