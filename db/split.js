const fs = require('fs');
const path = require('path');

const srcPath = 'c:/Projects/lms/extracted_strings.json';
const destDir = 'c:/Projects/lms/db/temp_splits';

if (!fs.existsSync(destDir)) {
  fs.mkdirSync(destDir, { recursive: true });
}

const data = JSON.parse(fs.readFileSync(srcPath, 'utf8'));

// courseId 1: 20 items (0-19)
const c1 = data.filter(x => x.courseId === 1);
fs.writeFileSync(path.join(destDir, 'course1_part1.json'), JSON.stringify(c1.slice(0, 10), null, 2), 'utf8');
fs.writeFileSync(path.join(destDir, 'course1_part2.json'), JSON.stringify(c1.slice(10, 20), null, 2), 'utf8');

// courseId 2: 16 items (20-35)
const c2 = data.filter(x => x.courseId === 2);
fs.writeFileSync(path.join(destDir, 'course2_part1.json'), JSON.stringify(c2.slice(0, 8), null, 2), 'utf8');
fs.writeFileSync(path.join(destDir, 'course2_part2.json'), JSON.stringify(c2.slice(8, 16), null, 2), 'utf8');

// courseId 3: 16 items (36-51)
const c3 = data.filter(x => x.courseId === 3);
fs.writeFileSync(path.join(destDir, 'course3_part1.json'), JSON.stringify(c3.slice(0, 8), null, 2), 'utf8');
fs.writeFileSync(path.join(destDir, 'course3_part2.json'), JSON.stringify(c3.slice(8, 16), null, 2), 'utf8');

// courseId 4: 12 items (52-63)
const c4 = data.filter(x => x.courseId === 4);
fs.writeFileSync(path.join(destDir, 'course4_part1.json'), JSON.stringify(c4, null, 2), 'utf8');

console.log('Files split successfully into temp_splits!');
