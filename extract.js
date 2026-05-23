const fs = require('fs');

let code = fs.readFileSync('generate-seed.js', 'utf8');

// Replace standard imports and writes to intercept
code = code.replace("const fs = require('fs');", "const fs = { writeFileSync() {} };");
code = code.replace("const bcrypt = require('bcryptjs');", "const bcrypt = { hashSync: () => 'mocked' };");
code = code.replace("const lessonsData = [];", "global.lessonsData = [];");
code = code.replace("fs.writeFileSync('db/seed.sql', sql);", "");

// Execute code
eval(code);

console.log('Total lessons intercepted:', global.lessonsData.length);

const summary = global.lessonsData.map(l => ({
  courseId: l.courseId,
  moduleTitle: l.moduleTitle,
  title: l.title,
  content: l.content,
  questions: l.questions.map(q => ({
    question: q.question,
    options: q.options,
    explanation: q.explanation
  }))
}));

fs.writeFileSync('extracted_strings.json', JSON.stringify(summary, null, 2));
console.log('Saved to extracted_strings.json');
