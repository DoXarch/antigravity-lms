import json
import os

folder = 'c:/Projects/lms/db/temp_splits/'
files = sorted(os.listdir(folder))
total_lessons = 0
for f in files:
    if f.endswith('.json') and not f.startswith('translated_'):
        path = os.path.join(folder, f)
        with open(path, 'r', encoding='utf-8') as file:
            data = json.load(file)
            print(f"{f}: {len(data)} lessons")
            total_lessons += len(data)
print(f"Total: {total_lessons} lessons")
