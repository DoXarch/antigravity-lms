import json
import os

folder = 'c:/Projects/lms/db/temp_splits/'
files = [
    'translated_course1_part1.json',
    'translated_course1_part2.json',
    'translated_course2_part1.json',
    'translated_course2_part2.json',
    'translated_course3_part1.json',
    'translated_course3_part2.json',
    'translated_course4_part1.json'
]

combined = []
for f in files:
    path = os.path.join(folder, f)
    with open(path, 'r', encoding='utf-8') as file:
        data = json.load(file)
        print(f"Loaded {f}: {len(data)} items")
        combined.extend(data)

output_path = 'c:/Projects/lms/db/translations_ru.json'
with open(output_path, 'w', encoding='utf-8') as file:
    json.dump(combined, file, ensure_ascii=False, indent=2)

print(f"Combined {len(combined)} items and saved to {output_path}")
