import json
import sys

path = 'c:/Projects/lms/db/translations_ru.json'
try:
    with open(path, 'r', encoding='utf-8') as f:
        data = json.load(f)
except Exception as e:
    print(f"Error loading JSON: {e}")
    sys.exit(1)

print(f"Loaded {len(data)} items.")
if len(data) != 64:
    print(f"ERROR: Expected 64 items, got {len(data)}.")
    sys.exit(1)

# Check structure of each item
for idx, item in enumerate(data):
    # Verify top-level fields
    for field in ['courseId', 'moduleTitle', 'title', 'content', 'moduleTitle_ru', 'title_ru', 'content_ru', 'questions']:
        if field not in item:
            print(f"ERROR: Item {idx} (courseId: {item.get('courseId')}) is missing field '{field}'")
            sys.exit(1)
    
    # Verify questions
    questions = item['questions']
    for q_idx, q in enumerate(questions):
        for q_field in ['question', 'options', 'explanation', 'question_ru', 'options_ru', 'explanation_ru']:
            if q_field not in q:
                print(f"ERROR: Item {idx}, question {q_idx} is missing field '{q_field}'")
                sys.exit(1)
        
        # Verify length of options_ru matches options
        if len(q['options']) != len(q['options_ru']):
            print(f"ERROR: Item {idx}, question {q_idx} options list length ({len(q['options'])}) does not match options_ru length ({len(q['options_ru'])})")
            sys.exit(1)

print("SUCCESS: All items contain expected original and Russian fields, option counts match, and there are exactly 64 items.")
