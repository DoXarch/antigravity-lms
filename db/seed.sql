
-- Pre-seeded user
INSERT INTO users (email, password_hash, name, role, xp, level, current_streak, last_activity) 
VALUES ('demo@lms.com', '$2b$10$woely440itmI/FPlK8.XOOM3KZegqfSSOwuF43UiaDPGqaGg7Uv06', 'Demo User', 'student', 847, 'Scholar', 12, datetime('now', '-1 hours'));

INSERT INTO achievements (id, name, name_ru, description, description_ru, icon, required_xp) VALUES
(1, 'First Lesson', 'Первый урок', 'Complete your first lesson.', 'Завершите свой первый урок.', 'medal', 10),
(2, 'Week Streak', 'Недельная серия', 'Maintain a 7-day study streak.', 'Поддерживайте 7-дневную серию занятий.', 'flame', 150),
(3, 'Quiz Master', 'Мастер квизов', 'Pass 5 quizzes with 100% score.', 'Пройдите 5 квизов на 100%.', 'check-circle', 300),
(4, 'Course Graduate', 'Выпускник курса', 'Complete an entire course.', 'Завершите целый курс.', 'award', 500);

INSERT INTO user_achievements (user_id, achievement_id, unlocked_at) VALUES
(1, 1, datetime('now', '-15 days')),
(1, 2, datetime('now', '-5 days')),
(1, 4, datetime('now', '-2 days'));

-- Courses
INSERT INTO courses (id, title, title_ru, description, description_ru, category, category_ru, difficulty, difficulty_ru, duration_minutes) VALUES
(1, 'JavaScript Fundamentals', 'Основы JavaScript', 'Master the core concepts of JavaScript, from variables to async/await.', 'Овладейте основными концепциями JavaScript, от переменных до async/await.', 'Programming', 'Программирование', 'Beginner', 'Новичок', 600),
(2, 'UX Design Principles', 'Принципы UX-дизайна', 'Learn how to create intuitive, accessible, and beautiful user experiences.', 'Научитесь создавать интуитивно понятные, доступные и красивые интерфейсы.', 'Design', 'Дизайн', 'Beginner', 'Новичок', 480),
(3, 'SQL & Databases', 'SQL и базы данных', 'Understand relational databases, schema design, and complex queries.', 'Поймите реляционные базы данных, проектирование схем и сложные запросы.', 'Data', 'Данные', 'Intermediate', 'Средний', 540),
(4, 'Technical Writing', 'Техническое писательство', 'Communicate complex technical concepts clearly and effectively.', 'Научитесь ясно и эффективно объяснять сложные технические концепции.', 'Communication', 'Коммуникации', 'Beginner', 'Новичок', 360);

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (1, 1, 'Module 1: Variables & Types', 'Модуль 1: Переменные и типы', 1);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (1, 1, 'Declaring Variables (let, const, var)', 'Объявление переменных (let, const, var)', 1, '<h2>Understanding Variable Declarations</h2>
<p>JavaScript offers three keywords to declare variables: <code>var</code>, <code>let</code>, and <code>const</code>. Understanding their scope and hoisting behaviors is essential for writing clean, bug-free code.</p>
<h3>var</h3>
<p>Historically, <code>var</code> was the only way to declare variables. It is function-scoped (or globally scoped if declared outside a function) and is hoisted to the top of its scope. Hoisting means the declaration is processed before code execution, initialized with <code>undefined</code>.</p>
<h3>let and const</h3>
<p>Introduced in ES6, <code>let</code> and <code>const</code> are block-scoped, meaning they only exist within the curly braces <code>{}</code> in which they are defined. They are also hoisted, but they are placed in a "Temporal Dead Zone" (TDZ) and cannot be accessed before their declaration line is executed.</p>
<ul>
    <li><strong>let:</strong> Allows re-assignment of values. Use this when the value of the variable will change over time.</li>
    <li><strong>const:</strong> Prevents re-assignment. It represents a constant reference. Note that object properties or array elements of a <code>const</code> variable can still be modified.</li>
</ul>', '<h2>Понимание объявления переменных</h2>
<p>В JavaScript есть три ключевых слова для объявления переменных: <code>var</code>, <code>let</code> и <code>const</code>. Понимание их области видимости и хоистинга (поднятия) имеет решающее значение для написания чистого кода без ошибок.</p>
<h3>var</h3>
<p>Исторически сложилось так, что ключевое слово <code>var</code> было единственным способом объявления переменных. Оно имеет функциональную область видимости (или глобальную, если объявлено вне функции) и подвергается хоистингу (поднятию) в начало своей области видимости. Хоистинг означает, что объявление обрабатывается до выполнения кода с инициализацией значением <code>undefined</code>.</p>
<h3>let и const</h3>
<p>Введенные в ES6 ключевые слова <code>let</code> и <code>const</code> имеют блочную область видимости, что означает, что они существуют только внутри фигурных скобок <code>{}</code>, в которых они определены. Они также подвергаются хоистингу, но помещаются во «временную мертвую зону» (TDZ) и доступ к ним не может быть получен до выполнения строки с их объявлением.</p>
<ul>
    <li><strong>let:</strong> Разрешает повторное присвоение значений. Используйте его, когда значение переменной будет меняться со временем.</li>
    <li><strong>const:</strong> Предотвращает повторное присвоение. Представляет собой константную ссылку. Обратите внимание, что свойства объекта или элементы массива переменной, объявленной с помощью <code>const</code>, все еще могут быть изменены.</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (1, 1, 'Which keyword introduces block scope and allows reassignment?', 'Какое ключевое слово вводит блочную область видимости и позволяет повторное присвоение?', '["var","let","const","def"]', '["var","let","const","def"]', 1, 'let is block-scoped and allows its value to be re-assigned later.', 'let имеет блочную область видимости и позволяет повторно присваивать значение позже.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (2, 1, 'What happens if you try to reassign a variable declared with const?', 'Что произойдет, если попытаться повторно присвоить значение переменной, объявленной с помощью const?', '["It silently fails.","It creates a global variable.","It throws a TypeError.","It re-declares the variable as let."]', '["Это приведет к автоматическому сбою без вывода ошибки.","Это создаст глобальную переменную.","Это вызовет TypeError.","Это повторно объявит переменную как let."]', 2, 'Assigning to a const variable throws a TypeError: Assignment to constant variable.', 'Присвоение значения переменной const вызывает ошибку TypeError: Assignment to constant variable.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (3, 1, 'What is the scope of a variable declared with var?', 'Какова область видимости переменной, объявленной с помощью var?', '["Block scope","Global scope only","Function scope (or global if declared outside)","Lexical scope only"]', '["Блочная область видимости","Только глобальная область видимости","Функциональная область видимости (или глобальная, если объявлена вне функции)","Только лексическая область видимости"]', 2, 'var variables are function-scoped, ignoring block boundaries like if statements or loops.', 'var переменные имеют функциональную область видимости, игнорируя границы блоков, такие как операторы if или циклы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (4, 1, 'What is the Temporal Dead Zone (TDZ) in JavaScript?', 'Что такое временная мертвая зона (TDZ) в JavaScript?', '["The period between entering scope and the variable declaration being evaluated","The time a server takes to process requests","A state where variables are garbage-collected","The zone inside asynchronous functions where variables expire"]', '["Период между входом в область видимости и вычислением объявления переменной","Время, необходимое серверу для обработки запросов","Состояние, при котором переменные собираются сборщиком мусора","Зона внутри асинхронных функций, где истекает срок действия переменных"]', 0, 'The TDZ is the period of execution where let or const variables are in scope but cannot be accessed before their declaration line is reached.', 'TDZ — это период выполнения, когда переменные let или const находятся в области видимости, но к ним нельзя получить доступ до того, как будет достигнута строка с их объявлением.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 1, datetime('now', '-20 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 1, 100, 1, datetime('now', '-20 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (2, 1, 'Primitive & Object Types', 'Примитивные типы и объекты', 1, '<h2>JavaScript Data Types</h2>
<p>JavaScript data types are divided into two main categories: Primitives and Objects.</p>
<h3>Primitives</h3>
<p>Primitives are immutable (their values cannot be changed) and are passed by value. There are 7 primitive types in JavaScript:</p>
<ol>
    <li><strong>Number:</strong> Double-precision float values.</li>
    <li><strong>String:</strong> Textual data.</li>
    <li><strong>Boolean:</strong> <code>true</code> or <code>false</code>.</li>
    <li><strong>Undefined:</strong> A variable that has been declared but not assigned a value.</li>
    <li><strong>Null:</strong> Represents the intentional absence of any object value.</li>
    <li><strong>Symbol:</strong> Unique and immutable identifiers.</li>
    <li><strong>BigInt:</strong> Integers of arbitrary precision.</li>
</ol>
<h3>Objects</h3>
<p>Objects are mutable collections of properties and are passed by reference. Arrays, functions, and standard key-value maps are all structural object types in JavaScript.</p>', '<h2>Типы данных в JavaScript</h2>
<p>Типы данных в JavaScript делятся на две основные категории: Примитивные типы и Объекты (ссылочные типы).</p>
<h3>Примитивные типы</h3>
<p>Примитивные типы неизменяемы (их значения не могут быть изменены) и передаются по значению. В JavaScript существует 7 примитивных типов:</p>
<ol>
    <li><strong>Number:</strong> Числа с плавающей точкой двойной точности.</li>
    <li><strong>String:</strong> Текстовые данные.</li>
    <li><strong>Boolean:</strong> <code>true</code> или <code>false</code>.</li>
    <li><strong>Undefined:</strong> Переменная, которая была объявлена, но ей не было присвоено значение.</li>
    <li><strong>Null:</strong> Представляет собой намеренное отсутствие какого-либо значения объекта.</li>
    <li><strong>Symbol:</strong> Уникальные и неизменяемые идентификаторы.</li>
    <li><strong>BigInt:</strong> Целые числа произвольной точности.</li>
</ol>
<h3>Объекты (ссылочные типы)</h3>
<p>Объекты — это изменяемые коллекции свойств, которые передаются по ссылке. Массивы, функции и стандартные словари «ключ-значение» являются структурными объектными типами в JavaScript.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (5, 2, 'Which of the following is NOT a primitive data type in JavaScript?', 'Что из следующего НЕ является примитивным типом данных в JavaScript?', '["String","Array","Boolean","Symbol"]', '["String","Array","Boolean","Symbol"]', 1, 'Arrays are structural object types, whereas String, Boolean, and Symbol are primitives.', 'Массивы (Array) представляют собой объекты (ссылочные типы), в то время как String, Boolean и Symbol являются примитивными типами.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (6, 2, 'What does typeof null return in JavaScript?', 'Что возвращает typeof null в JavaScript?', '["''null''","''undefined''","''object''","''string''"]', '["''null''","''undefined''","''object''","''string''"]', 2, 'typeof null returns ''object''. This is a historical bug in JavaScript that was never fixed to maintain backward compatibility.', 'typeof null возвращает ''object''. Это историческая ошибка в JavaScript, которая не была исправлена ради сохранения обратной совместимости.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (7, 2, 'Which type is used to represent integers of arbitrary precision?', 'Какой тип используется для представления целых чисел произвольной точности?', '["Number","Float","Decimal","BigInt"]', '["Number","Float","Decimal","BigInt"]', 3, 'BigInt was introduced to represent whole numbers larger than 2^53 - 1 safely.', 'BigInt был введен для безопасного представления целых чисел, превышающих 2^53 - 1.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (8, 2, 'How are primitive values compared in JavaScript?', 'Как сравниваются примитивные значения в JavaScript?', '["By reference","By value","By type only","By identity in memory"]', '["По ссылке","По значению","Только по типу","По идентичности в памяти"]', 1, 'Primitives are compared by value. Two strings are equal if they contain the exact same characters.', 'Примитивные типы сравниваются по значению. Две строки равны, если они содержат абсолютно одинаковые символы.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 2, datetime('now', '-19 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 2, 100, 1, datetime('now', '-19 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (3, 1, 'Type Coercion & Comparison (== vs ===)', 'Приведение типов и сравнение (== против ===)', 1, '<h2>Understanding Comparison Operators</h2>
<p>JavaScript supports both loose comparison (<code>==</code>) and strict comparison (<code>===</code>). The difference lies in how they handle operands of different types.</p>
<h3>Type Coercion</h3>
<p>Type coercion is the automatic or implicit conversion of values from one data type to another. For example, when adding a number and a string (<code>5 + ''5''</code>), JavaScript coerces the number to a string and returns <code>''55''</code>.</p>
<h3>Loose Equality (==)</h3>
<p>The loose equality operator compares two values for equality after performing type conversion if the types are different. This can lead to unexpected behaviors:</p>
<pre><code>0 == false // true
'''' == 0    // true
null == undefined // true
</code></pre>
<h3>Strict Equality (===)</h3>
<p>The strict equality operator compares both the values and the types. No type coercion occurs. If the types are different, it returns <code>false</code>. It is highly recommended to use <code>===</code> to avoid bugs.</p>', '<h2>Понимание операторов сравнения</h2>
<p>JavaScript поддерживает как нестрогое сравнение (<code>==</code>), так и строгое сравнение (<code>===</code>). Разница заключается в том, как они обрабатывают операнды разных типов.</p>
<h3>Приведение типов</h3>
<p>Приведение типов — это автоматическое или неявное преобразование значений из одного типа данных в другой. Например, при сложении числа и строки (<code>5 + ''5''</code>) JavaScript приводит число к строке и возвращает <code>''55''</code>.</p>
<h3>Нестрогое равенство (==)</h3>
<p>Оператор нестрогого равенства сравнивает два значения на равенство после выполнения приведения типов, если типы различаются. Это может привести к неожиданному поведению:</p>
<pre><code>0 == false // true
'''' == 0    // true
null == undefined // true
</code></pre>
<h3>Строгое равенство (===)</h3>
<p>Оператор строгого равенства сравнивает как значения, так и типы. Приведение типов не происходит. Если типы различаются, он возвращает <code>false</code>. Настоятельно рекомендуется использовать <code>===</code> во избежание багов.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (9, 3, 'What is the main difference between == and ===?', 'В чем основное отличие между == и ===?', '["== performs type coercion before comparing; === does not.","=== performs type coercion; == does not.","== is faster than ===.","=== compares references; == compares values."]', '["== выполняет приведение типов перед сравнением; === этого не делает.","=== выполняет приведение типов; == этого не делает.","== работает быстрее, чем ===.","=== сравнивает ссылки; == сравнивает значения."]', 0, '== attempts to convert different types to a common type before comparison, while === checks both type and value equality without coercion.', '== пытается преобразовать разные типы к общему типу перед сравнением, тогда как === проверяет равенство как типов, так и значений без приведения типов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (10, 3, 'What is the result of ''5'' == 5 and ''5'' === 5?', 'Каков результат выражений ''5'' == 5 и ''5'' === 5?', '["false and false","true and true","true and false","false and true"]', '["false и false","true и true","true и false","false и true"]', 2, '''5'' == 5 evaluates to true because the string ''5'' is coerced to the number 5. ''5'' === 5 evaluates to false because they are of different types (string vs number).', '''5'' == 5 возвращает true, так как строка ''5'' приводится к числу 5. ''5'' === 5 возвращает false, поскольку они имеют разные типы (строка против числа).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (11, 3, 'What does null == undefined evaluate to?', 'Чему равно выражение null == undefined?', '["true","false","TypeError","undefined"]', '["true","false","TypeError","undefined"]', 0, 'Using loose equality (==), null and undefined are equal to each other.', 'При использовании нестрогого равенства (==) null и undefined равны друг другу.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (12, 3, 'What is the result of [] == false?', 'Каков результат выражения [] == false?', '["true","false","TypeError","undefined"]', '["true","false","TypeError","undefined"]', 0, 'An empty array is coerced to an empty string, which is then coerced to 0, matching the coercion of false to 0. Hence, it evaluates to true.', 'Пустой массив приводится к пустой строке, которая затем приводится к 0, что совпадает с приведением false к 0. Следовательно, выражение вычисляется в true.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 3, datetime('now', '-18 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 3, 100, 1, datetime('now', '-18 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (4, 1, 'Template Literals & Methods', 'Шаблонные литералы и методы', 1, '<h2>String Manipulation & Templates</h2>
<p>Strings are a core primitive type. ES6 introduced template literals to make string formatting, concatenation, and multi-line strings much cleaner.</p>
<h3>Template Literals</h3>
<p>Template literals are enclosed in backticks (<code>`</code>) instead of single or double quotes. They allow you to embed expressions directly using the syntax <code>${expression}</code>.</p>
<pre><code>const name = "Alice";
console.log(`Hello, ${name}!`); // "Hello, Alice!"
</code></pre>
<h3>Essential String Methods</h3>
<p>JavaScript provides many built-in methods to manipulate strings:</p>
<ul>
    <li><code>indexOf(substring)</code>: Returns the index of the first occurrence of the substring.</li>
    <li><code>slice(start, end)</code>: Extracts a section of a string and returns it as a new string.</li>
    <li><code>replace(target, replacement)</code>: Replaces occurrences of a substring.</li>
    <li><code>trim()</code>: Removes whitespace from both ends of the string.</li>
</ul>', '<h2>Строковые манипуляции и шаблоны</h2>
<p>Строки являются ключевым примитивным типом. В ES6 были введены шаблонные литералы, чтобы сделать форматирование строк, конкатенацию и многострочные строки гораздо более лаконичными.</p>
<h3>Шаблонные литералы</h3>
<p>Шаблонные литералы заключаются в обратные кавычки (<code>`</code>) вместо одинарных или двойных. Они позволяют внедрять выражения напрямую с использованием синтаксиса <code>${выражение}</code>.</p>
<pre><code>const name = "Alice";
console.log(`Hello, ${name}!`); // "Hello, Alice!"
</code></pre>
<h3>Основные методы работы со строками</h3>
<p>JavaScript предоставляет множество встроенных методов для работы со строками:</p>
<ul>
    <li><code>indexOf(substring)</code>: Возвращает индекс первого вхождения подстроки.</li>
    <li><code>slice(start, end)</code>: Вырезает часть строки и возвращает её в виде новой строки.</li>
    <li><code>replace(target, replacement)</code>: Заменяет вхождения подстроки.</li>
    <li><code>trim()</code>: Удаляет пробельные символы с обоих концов строки.</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (13, 4, 'Which characters are used to define a template literal?', 'Какие символы используются для определения шаблонного литерала?', '["Single quotes ('''')","Double quotes (\"\")","Backticks (``)","Parentheses (())"]', '["Одинарные кавычки ('''')","Двойные кавычки (\"\")","Обратные кавычки (``)","Круглые скобки (())"]', 2, 'Backticks (``) are used to define template literals in JavaScript.', 'Обратные кавычки (``) используются для определения шаблонных литералов в JavaScript.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (14, 4, 'How do you embed an expression inside a template literal?', 'Как внедрить выражение внутрь шаблонного литерала?', '["#(expression)","${expression}","{{expression}}","[expression]"]', '["#(expression)","${expression}","{{expression}}","[expression]"]', 1, 'The syntax ${expression} is used to inject dynamic variables and expressions into a template literal.', 'Синтаксис ${expression} используется для внедрения динамических переменных и выражений в шаблонный литерал.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (15, 4, 'What does the String method slice(1, 4) do?', 'Что делает метод строк slice(1, 4)?', '["Extracts characters from index 1 up to (but not including) index 4","Extracts characters from index 1 to 4 inclusive","Removes characters from index 1 to 4","Splits the string into 4 parts starting from index 1"]', '["Извлекает символы с индекса 1 до индекса 4, не включая его","Извлекает символы с индекса 1 до 4 включительно","Удаляет символы с индекса 1 до 4","Разделяет строку на 4 части, начиная с индекса 1"]', 0, 'slice(start, end) extracts text starting at ''start'' up to, but not including, the ''end'' index.', 'slice(start, end) извлекает текст начиная с индекса ''start'' до (но не включая) индекса ''end''.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (16, 4, 'Which method removes whitespace from both ends of a string?', 'Какой метод удаляет пробельные символы с обоих концов строки?', '["strip()","clean()","trim()","truncate()"]', '["strip()","clean()","trim()","truncate()"]', 2, 'The trim() method removes whitespace characters from the beginning and the end of a string.', 'Метод trim() удаляет пробельные символы в начале и в конце строки.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 4, datetime('now', '-17 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 4, 100, 1, datetime('now', '-17 days'));

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (2, 1, 'Module 2: Functions & Scope', 'Модуль 2: Функции и область видимости', 2);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (5, 2, 'Function Declarations vs Expressions', 'Объявления функций против функциональных выражений', 1, '<h2>Defining Functions</h2>
<p>In JavaScript, functions can be defined in multiple ways, primarily as Function Declarations or Function Expressions. The key difference lies in hoisting behavior.</p>
<h3>Function Declarations</h3>
<p>A function declaration defines a named function using the <code>function</code> keyword. Because of hoisting, you can invoke a function declaration before it is defined in the source code.</p>
<pre><code>greet(); // "Hello!"
function greet() {
  console.log("Hello!");
}
</code></pre>
<h3>Function Expressions</h3>
<p>A function expression defines a function inside an expression (often assigned to a variable). Function expressions are not hoisted in the same way; if assigned to a <code>let</code> or <code>const</code> variable, they cannot be called before they are declared.</p>
<pre><code>// This will throw a ReferenceError:
sayHi(); 
const sayHi = function() {
  console.log("Hi!");
};
</code></pre>', '<h2>Определение функций</h2>
<p>В JavaScript функции можно определять несколькими способами, в первую очередь как Объявления функций (Function Declarations) или Функциональные выражения (Function Expressions). Основное отличие заключается в поведении хоистинга (поднятия).</p>
<h3>Объявления функций</h3>
<p>Объявление функции определяет именованную функцию с помощью ключевого слова <code>function</code>. Благодаря хоистингу (поднятию), вы можете вызывать объявленную функцию до её определения в исходном коде.</p>
<pre><code>greet(); // "Hello!"
function greet() {
  console.log("Hello!");
}
</code></pre>
<h3>Функциональные выражения</h3>
<p>Функциональное выражение определяет функцию внутри выражения (часто присваивая её переменной). Функциональные выражения не поднимаются таким же образом; если функция присвоена переменной <code>let</code> или <code>const</code>, её нельзя вызвать до её объявления в коде.</p>
<pre><code>// Это вызовет ошибку ReferenceError:
sayHi(); 
const sayHi = function() {
  console.log("Hi!");
};
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (17, 5, 'Which function type can be called before its definition in the code?', 'Какой тип функций можно вызывать до их объявления в коде?', '["Function Expression","Function Declaration","Arrow Function","Anonymous Function"]', '["Функциональное выражение","Объявление функции","Стрелочная функция","Анонимная функция"]', 1, 'Function Declarations are fully hoisted, allowing them to be invoked anywhere in their containing scope.', 'Объявления функций полностью поднимаются (hoisted), что позволяет вызывать их в любом месте содержащей их области видимости.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (18, 5, 'What type of error is thrown when calling a const-assigned function expression before its declaration?', 'Какая ошибка возникнет при вызове функционального выражения, присвоенного переменной const, до его объявления?', '["TypeError","ReferenceError","SyntaxError","RangeError"]', '["TypeError","ReferenceError","SyntaxError","RangeError"]', 1, 'It throws a ReferenceError because the variable is in the Temporal Dead Zone (TDZ) and hasn''t been initialized.', 'Будет вызвана ошибка ReferenceError, поскольку переменная находится во временной мертвой зоне (TDZ) и еще не была инициализирована.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (19, 5, 'What is an anonymous function?', 'Что такое анонимная функция?', '["A function with no name","A function that cannot be called","A function declared without the function keyword","A function that has no parameters"]', '["Функция без имени","Функция, которую невозможно вызвать","Функция, объявленная без ключевого слова function","Функция без параметров"]', 0, 'An anonymous function is a function defined without an explicit identifier/name.', 'Анонимная функция — это функция, определенная без явного идентификатора (имени).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (20, 5, 'Which keyword can be used inside a function to return a value to the caller?', 'Какое ключевое слово используется внутри функции для возврата значения вызывающему коду?', '["give","send","return","output"]', '["give","send","return","output"]', 2, 'The return statement ends function execution and specifies a value to be returned to the function caller.', 'Инструкция return завершает выполнение функции и указывает значение, возвращаемое вызывающему коду.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 5, datetime('now', '-16 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 5, 100, 1, datetime('now', '-16 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (6, 2, 'Arrow Functions & Lexical this', 'Стрелочные функции и лексический this', 1, '<h2>Modern JavaScript Arrow Functions</h2>
<p>ES6 introduced arrow functions (<code>() => {}</code>), which provide a shorter syntax and change how the <code>this</code> keyword behaves.</p>
<h3>Syntax Shortcuts</h3>
<p>If an arrow function has only one parameter, parenthese are optional. If it contains only a single expression, the curly braces and the <code>return</code> keyword can be omitted:</p>
<pre><code>const double = x => x * 2;
</code></pre>
<h3>Lexical this</h3>
<p>Standard functions define their own <code>this</code> context based on how they are called (e.g. as a method, globally, or with call/apply). Arrow functions do not have their own <code>this</code> binding. Instead, they inherit <code>this</code> from their surrounding lexical scope. This is extremely useful for callbacks, especially inside classes or event handlers.</p>', '<h2>Современные стрелочные функции в JavaScript</h2>
<p>В ES6 были введены стрелочные функции (<code>() => {}</code>), которые обеспечивают более короткий синтаксис и изменяют поведение ключевого слова <code>this</code>.</p>
<h3>Сокращения синтаксиса</h3>
<p>Если у стрелочной функции только один параметр, круглые скобки необязательны. Если она содержит только одно выражение, фигурные скобки и ключевое слово <code>return</code> можно опустить:</p>
<pre><code>const double = x => x * 2;
</code></pre>
<h3>Лексический this</h3>
<p>Обычные функции определяют свой собственный контекст <code>this</code> в зависимости от того, как они вызваны (например, как метод, глобально или с помощью call/apply). Стрелочные функции не имеют своей привязки <code>this</code>. Вместо этого они наследуют <code>this</code> из окружающей лексической области видимости. Это чрезвычайно полезно для обратных вызовов, особенно внутри классов или обработчиков событий.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (21, 6, 'How do arrow functions determine the value of ''this''?', 'Как стрелочные функции определяют значение ''this''?', '["Based on the object that calls them","They inherit it from their enclosing lexical context.","It is always undefined.","It is always the global window object."]', '["На основе объекта, который их вызывает","Они наследуют его из окружающего лексического контекста.","Оно всегда равно undefined.","Оно всегда ссылается на глобальный объект window."]', 1, 'Arrow functions do not have their own ''this''. They capture the ''this'' value of the enclosing execution context.', 'Стрелочные функции не имеют собственного значения ''this''. Они захватывают значение ''this'' из окружающего контекста выполнения.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (22, 6, 'Which of the following is a valid arrow function shorthand for: (x) => { return x + 1; }?', 'Какое из следующих выражений является допустимым сокращением стрелочной функции для: (x) => { return x + 1; }?', '["x => x + 1","x => { x + 1 }","() => x + 1","x -> x + 1"]', '["x => x + 1","x => { x + 1 }","() => x + 1","x -> x + 1"]', 0, 'If there is only one argument, parentheses can be omitted, and with a single expression, the braces and return keyword are implied.', 'Если аргумент один, круглые скобки можно опустить, а при наличии одного выражения фигурные скобки и ключевое слово return подразумеваются автоматически.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (23, 6, 'Can arrow functions be used as constructors with the ''new'' keyword?', 'Можно ли использовать стрелочные функции в качестве конструкторов с ключевым словом ''new''?', '["Yes, always.","Yes, if they have a name.","No, they throw a TypeError.","No, they return null instead of an object."]', '["Да, всегда.","Да, если у них есть имя.","Нет, они вызывают ошибку TypeError.","Нет, они возвращают null вместо объекта."]', 2, 'Arrow functions lack a prototype property and a constructor construct, meaning they cannot be invoked with ''new''.', 'У стрелочных функций отсутствует свойство prototype и конструктор, поэтому их нельзя вызывать с помощью ключевого слова ''new''.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (24, 6, 'Do arrow functions have their own ''arguments'' object?', 'Есть ли у стрелочных функций собственный объект ''arguments''?', '["Yes, just like normal functions.","No, they inherit it from the parent scope.","Yes, but only in strict mode.","No, they use parameters instead."]', '["Да, как и у обычных функций.","Нет, они наследуют его из родительской области видимости.","Да, но только в строгом режиме.","Нет, вместо этого они используют параметры."]', 1, 'Arrow functions do not have their own ''arguments'' object. They inherit ''arguments'' lexically from their enclosing scope.', 'Стрелочные функции не имеют своего объекта ''arguments''. Они наследуют его лексически от окружающей области видимости.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 6, datetime('now', '-15 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 6, 100, 1, datetime('now', '-15 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (7, 2, 'Understanding Scope & Scope Chain', 'Понимание области видимости и цепочки областей видимости', 1, '<h2>Understanding Scope</h2>
<p>Scope determines the visibility and accessibility of variables and functions in different parts of your code.</p>
<h3>Types of Scope</h3>
<ul>
    <li><strong>Global Scope:</strong> Variables declared outside of any function or block are globally accessible.</li>
    <li><strong>Function Scope:</strong> Variables declared within a function using <code>var</code>, <code>let</code>, or <code>const</code> are local to that function.</li>
    <li><strong>Block Scope:</strong> Variables declared with <code>let</code> or <code>const</code> inside curly braces <code>{}</code> are only accessible inside that block.</li>
</ul>
<h3>The Scope Chain</h3>
<p>When resolving a variable, JavaScript starts at the current inner-most scope and searches outwards through nested scopes until it finds the variable or reaches the global scope. If the variable is not found anywhere, a <code>ReferenceError</code> is thrown.</p>', '<h2>Понимание области видимости</h2>
<p>Область видимости определяет видимость и доступность переменных и функций в различных частях вашего кода.</p>
<h3>Типы областей видимости</h3>
<ul>
    <li><strong>Глобальная область видимости:</strong> Переменные, объявленные вне любой функции или блока, доступны глобально.</li>
    <li><strong>Функциональная область видимости:</strong> Переменные, объявленные внутри функции с помощью <code>var</code>, <code>let</code> или <code>const</code>, являются локальными для этой функции.</li>
    <li><strong>Блочная область видимости:</strong> Переменные, объявленные с помощью <code>let</code> или <code>const</code> внутри фигурных скобок <code>{}</code>, доступны только внутри этого блока.</li>
</ul>
<h3>Цепочка областей видимости (Scope Chain)</h3>
<p>При разрешении переменной JavaScript начинает с самой внутренней текущей области видимости и ищет ее во внешних вложенных областях видимости, пока не найдет переменную или не достигнет глобальной области видимости. Если переменная не найдена нигде, генерируется ошибка <code>ReferenceError</code>.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (25, 7, 'What is block scope in JavaScript?', 'Что такое блочная область видимости в JavaScript?', '["Variables only accessible inside functions","Variables only accessible inside curly braces ({})","Variables accessible anywhere in the script","Variables stored in the browser storage"]', '["Переменные доступны только внутри функций","Переменные доступны только внутри фигурных скобок ({})","Переменные доступны в любом месте скрипта","Переменные хранятся в памяти браузера"]', 1, 'Block scope restricts variable accessibility to the specific block (e.g. inside an if, for, or raw curly braces) where it was defined using let or const.', 'Блочная область видимости ограничивает доступ к переменной конкретным блоком (например, внутри if, for или просто фигурных скобок), в котором она была определена с помощью let или const.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (26, 7, 'What happens if a variable is not found in the local scope?', 'Что происходит, если переменная не найдена в локальной области видимости?', '["The engine looks in the parent/outer scopes.","It immediately throws an error.","It creates a variable with a value of null.","It restarts the function execution."]', '["Движок ищет ее в родительских/внешних областях видимости.","Сразу же генерируется ошибка.","Создается переменная со значением null.","Перезапускается выполнение функции."]', 0, 'JavaScript traverses the scope chain outwards, looking at parent scopes until it finds the variable or reaches the global scope.', 'JavaScript проходит по цепочке областей видимости наружу, проверяя родительские области видимости, пока не найдет переменную или не достигнет глобальной области видимости.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (27, 7, 'Which declaration keyword does NOT respect block scope?', 'Какое ключевое слово для объявления переменных НЕ учитывает блочную область видимости?', '["let","const","var","class"]', '["let","const","var","class"]', 2, 'var is function-scoped and does not recognize block bounds.', 'var имеет функциональную область видимости и не распознает границы блоков.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (28, 7, 'What is lexical scope?', 'Что такое лексическая область видимости?', '["Scope determined at runtime during execution","Scope determined at compile time by the placement of variables in source code","Scope that changes dynamically based on function callers","Scope limited to class definitions only"]', '["Область видимости, определяемая во время выполнения кода","Область видимости, определяемая на этапе компиляции по расположению переменных в исходном коде","Область видимости, которая динамически меняется в зависимости от вызывающих функций","Область видимости, ограниченная только определениями классов"]', 1, 'Lexical scope means that nested functions have access to variables declared in their outer scope based on where they are written in the code.', 'Лексическая область видимости означает, что вложенные функции имеют доступ к переменным, объявленным во внешней области видимости, на основе того, где эти функции написаны в коде.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 7, datetime('now', '-14 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 7, 100, 1, datetime('now', '-14 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (8, 2, 'Closures & Lexical Environments', 'Замыкания и лексическое окружение', 1, '<h2>Mastering Closures</h2>
<p>A closure is a fundamental concept in JavaScript. It is the combination of a function bundled together with references to its surrounding state (the lexical environment).</p>
<h3>How Closures Work</h3>
<p>In JavaScript, functions retain access to their lexical scope even when they are executed outside that scope. This happens because the inner function keeps a reference to its outer lexical environment.</p>
<pre><code>function makeCounter() {
  let count = 0;
  return function() {
    return ++count;
  };
}
const counter = makeCounter();
console.log(counter()); // 1
console.log(counter()); // 2
</code></pre>
<h3>Practical Applications</h3>
<p>Closures are commonly used for:
<ul>
    <li>Data encapsulation/private variables.</li>
    <li>State preservation in callbacks and event handlers.</li>
    <li>Function currying and partial application.</li>
</ul></p>', '<h2>Освоение замыканий</h2>
<p>Замыкание — это фундаментальная концепция в JavaScript. Она представляет собой комбинацию функции, связанной со ссылками на ее окружение (лексическое окружение).</p>
<h3>Как работают замыкания</h3>
<p>В JavaScript функции сохраняют доступ к своей лексической области видимости даже тогда, когда они выполняются за пределами этой области видимости. Это происходит потому, что внутренняя функция сохраняет ссылку на свое внешнее лексическое окружение.</p>
<pre><code>function makeCounter() {
  let count = 0;
  return function() {
    return ++count;
  };
}
const counter = makeCounter();
console.log(counter()); // 1
console.log(counter()); // 2
</code></pre>
<h3>Практическое применение</h3>
<p>Замыкания обычно используются для:
<ul>
    <li>Инкапсуляции данных / создания приватных переменных.</li>
    <li>Сохранения состояния в обратных вызовах (callbacks) и обработчиках событий.</li>
    <li>Каррирования функций и частичного применения.</li>
</ul></p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (29, 8, 'What is a closure in JavaScript?', 'Что такое замыкание в JavaScript?', '["A function that returns another function","The combination of a function and its lexical environment","A method to close database connections","A strict mode restriction"]', '["Функция, которая возвращает другую функцию","Комбинация функции и ее лексического окружения","Метод для закрытия соединений с базой данных","Ограничение строгого режима (strict mode)"]', 1, 'A closure allows an inner function to remember and access variables from its outer scope even after the outer function has completed execution.', 'Замыкание позволяет внутренней функции запоминать переменные из внешней области видимости и обращаться к ним даже после того, как внешняя функция завершила свое выполнение.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (30, 8, 'In the counter example, why does ''count'' persist after ''makeCounter'' finishes?', 'Почему в примере с counter переменная ''count'' сохраняется после завершения работы ''makeCounter''?', '["Because ''count'' is a global variable","Because the returned function maintains a closure over the lexical environment of ''makeCounter''","Because JavaScript does not delete unused variables","Because it is stored in the session cookie"]', '["Потому что ''count'' является глобальной переменной","Потому что возвращаемая функция сохраняет замыкание над лексическим окружением ''makeCounter''","Потому что JavaScript не удаляет неиспользуемые переменные","Потому что она сохраняется в сессионной cookie"]', 1, 'The returned function holds a reference to the environment where ''count'' was created, preventing garbage collection of ''count''.', 'Возвращаемая функция сохраняет ссылку на окружение, в котором была создана переменная ''count'', что предотвращает ее удаление сборщиком мусора.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (31, 8, 'What is a primary benefit of using closures?', 'В чем основное преимущество использования замыканий?', '["Faster loop executions","Reducing memory footprint of scripts","Data encapsulation and private variables","Auto-formatting code styles"]', '["Более быстрое выполнение циклов","Снижение объема потребляемой скриптами памяти","Инкапсуляция данных и приватные переменные","Автоматическое форматирование стиля кода"]', 2, 'Closures allow developers to simulate private variables, exposing only authorized methods to modify internal state.', 'Замыкания позволяют разработчикам симулировать приватные переменные, предоставляя доступ к изменению внутреннего состояния только через авторизованные методы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (32, 8, 'Can a closure access variables from an outer function that has already returned?', 'Может ли замыкание получить доступ к переменным внешней функции, которая уже завершила выполнение?', '["Yes, this is the core characteristic of closures.","No, it throws a ReferenceError.","Only if they were declared with var.","Only in asynchronous functions."]', '["Да, это ключевая особенность замыканий.","Нет, возникнет ошибка ReferenceError.","Только если они были объявлены с помощью var.","Только в асинхронных функциях."]', 0, 'Yes, closures capture and preserve variable references from their containing scope after the outer function executes.', 'Да, замыкания захватывают и сохраняют ссылки на переменные из содержащей их области видимости после того, как внешняя функция выполнилась.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 8, datetime('now', '-13 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 8, 100, 1, datetime('now', '-13 days'));

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (3, 1, 'Module 3: Arrays & Objects', 'Модуль 3: Массивы и объекты', 3);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (9, 3, 'Array Methods (map, filter, reduce)', 'Методы массивов (map, filter, reduce)', 1, '<h2>Functional Array Operations</h2>
<p>JavaScript provides powerful array methods for mapping, filtering, and reducing arrays in a clean, declarative style.</p>
<h3>map</h3>
<p>The <code>map()</code> method creates a new array populated with the results of calling a provided function on every element in the calling array. It is non-mutating.</p>
<pre><code>const doubles = [1, 2, 3].map(x => x * 2); // [2, 4, 6]
</code></pre>
<h3>filter</h3>
<p>The <code>filter()</code> method creates a shallow copy of a portion of a given array, filtered down to just the elements that pass the test implemented by the provided function.</p>
<pre><code>const evens = [1, 2, 3, 4].filter(x => x % 2 === 0); // [2, 4]
</code></pre>
<h3>reduce</h3>
<p>The <code>reduce()</code> method executes a user-supplied "reducer" callback function on each element of the array, passing in the return value from the calculation on the preceding element. The final result of running the reducer across all elements is a single value.</p>', '<h2>Функциональные операции с массивами</h2>
<p>JavaScript предоставляет мощные методы массивов для отображения, фильтрации и свертки массивов в чистом декларативном стиле.</p>
<h3>map</h3>
<p>Метод <code>map()</code> создает новый массив, заполненный результатами вызова переданной функции для каждого элемента вызывающего массива. Он не изменяет исходный массив.</p>
<pre><code>const doubles = [1, 2, 3].map(x => x * 2); // [2, 4, 6]
</code></pre>
<h3>filter</h3>
<p>Метод <code>filter()</code> создает поверхностную копию части исходного массива, отфильтрованную только по тем элементам, которые проходят проверку, реализованную переданной функцией.</p>
<pre><code>const evens = [1, 2, 3, 4].filter(x => x % 2 === 0); // [2, 4]
</code></pre>
<h3>reduce</h3>
<p>Метод <code>reduce()</code> выполняет переданную функцию обратного вызова («редьюсер») для каждого элемента массива, передавая в нее возвращаемое значение вычисления на предыдущем шаге. Конечным результатом работы редьюсера по всем элементам является одно результирующее значение.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (33, 9, 'Which array method returns a new array of the same length containing modified values?', 'Какой метод массива возвращает новый массив той же длины, содержащий измененные значения?', '["filter","forEach","map","reduce"]', '["filter","forEach","map","reduce"]', 2, 'map() transforms each element in an array and returns a new array of identical length.', 'map() преобразует каждый элемент массива и возвращает новый массив точно такой же длины.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (34, 9, 'What does the filter() method do?', 'Что делает метод filter()?', '["Modifies every element in place","Returns a new array containing elements that pass a test condition","Combines all elements into a single value","Finds the index of the first matching element"]', '["Изменяет каждый элемент на месте","Возвращает новый массив, содержащий элементы, прошедшие проверку","Объединяет все элементы в одно значение","Находит индекс первого подходящего элемента"]', 1, 'filter() returns a subset of elements that return true for the callback predicate.', 'filter() возвращает подмножество элементов, для которых функция обратного вызова возвращает true.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (35, 9, 'What is the purpose of the second argument of reduce()?', 'Для чего нужен второй аргумент метода reduce()?', '["The callback function","The index to start at","The initial value of the accumulator","The length constraint"]', '["Функция обратного вызова","Индекс, с которого следует начать","Начальное значение аккумулятора","Ограничение по длине"]', 2, 'The second parameter of reduce specifies the initial value of the accumulator on the first call.', 'Второй параметр метода reduce задает начальное значение аккумулятора при первом вызове.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (36, 9, 'Does map() mutate the original array?', 'Изменяет ли метод map() исходный массив?', '["No, it returns a new array.","Yes, it modifies the elements in place.","Only if declared with let.","Yes, if the array contains objects."]', '["Нет, он возвращает новый массив.","Да, он изменяет элементы на месте.","Только если объявлен с помощью let.","Да, если массив содержит объекты."]', 0, 'map() is pure and does not mutate the array it is called on; it returns a fresh array.', 'map() является чистой функцией и не изменяет исходный массив, для которого он был вызван; он возвращает новый массив.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 9, datetime('now', '-12 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 9, 100, 1, datetime('now', '-12 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (10, 3, 'Working with Objects', 'Работа с объектами', 1, '<h2>Understanding JavaScript Objects</h2>
<p>Objects are key-value collections that form the backbone of JavaScript. They can be created using the literal syntax <code>{}</code>.</p>
<h3>Accessing Properties</h3>
<p>Properties can be accessed using either dot notation (<code>obj.property</code>) or bracket notation (<code>obj[''property'']</code>).</p>
<ul>
    <li><strong>Dot Notation:</strong> Cleaner and easier to read. However, keys must be valid JavaScript identifiers.</li>
    <li><strong>Bracket Notation:</strong> Necessary when property keys contain spaces, special characters, or are determined dynamically via variables.</li>
</ul>
<pre><code>const user = { name: "Bob", "user-role": "admin" };
console.log(user.name); // Bob
console.log(user["user-role"]); // admin
</code></pre>
<h3>Object Methods</h3>
<p>The global <code>Object</code> constructor provides useful utilities:</p>
<ul>
    <li><code>Object.keys(obj)</code>: Returns an array of keys.</li>
    <li><code>Object.values(obj)</code>: Returns an array of values.</li>
    <li><code>Object.entries(obj)</code>: Returns an array of key-value pairs.</li>
</ul>', '<h2>Понимание объектов в JavaScript</h2>
<p>Объекты — это коллекции пар «ключ-значение», которые составляют основу JavaScript. Их можно создавать с помощью литерального синтаксиса <code>{}</code>.</p>
<h3>Доступ к свойствам</h3>
<p>Доступ к свойствам можно получить с помощью точечной нотации (<code>obj.property</code>) или квадратных скобок (<code>obj[''property'']</code>).</p>
<ul>
    <li><strong>Точечная нотация:</strong> Более чистый и простой для чтения способ. Однако ключи должны быть допустимыми идентификаторами JavaScript.</li>
    <li><strong>Квадратные скобки:</strong> Необходимы, когда ключи свойств содержат пробелы, специальные символы или определяются динамически с помощью переменных.</li>
</ul>
<pre><code>const user = { name: "Bob", "user-role": "admin" };
console.log(user.name); // Bob
console.log(user["user-role"]); // admin
</code></pre>
<h3>Методы объектов</h3>
<p>Глобальный конструктор <code>Object</code> предоставляет полезные служебные методы:</p>
<ul>
    <li><code>Object.keys(obj)</code>: Возвращает массив ключей.</li>
    <li><code>Object.values(obj)</code>: Возвращает массив значений.</li>
    <li><code>Object.entries(obj)</code>: Возвращает массив пар [ключ, значение].</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (37, 10, 'Which notation MUST be used if the property name is stored in a variable?', 'Какую нотацию ОБЯЗАТЕЛЬНО нужно использовать, если имя свойства хранится в переменной?', '["Dot notation","Bracket notation","Arrow notation","String notation"]', '["Точечная нотация","Квадратные скобки","Стрелочная нотация","Строковая нотация"]', 1, 'Bracket notation resolves the expression inside the brackets to determine the property key dynamically.', 'Квадратные скобки вычисляют выражение внутри них, позволяя динамически определять ключ свойства.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (38, 10, 'What is returned by Object.keys(obj)?', 'Что возвращает Object.keys(obj)?', '["An array of keys","An array of values","An array of arrays of keys and values","A JSON string"]', '["Массив ключей","Массив значений","Массив массивов ключей и значений","Строку JSON"]', 0, 'Object.keys() returns an array containing the enumerable string-keyed property names of the object.', 'Object.keys() возвращает массив, содержащий имена собственных перечисляемых строковых свойств объекта.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (39, 10, 'What is the output of Object.values({ a: 1, b: 2 })?', 'Что возвращает Object.values({ a: 1, b: 2 })?', '["[''a'', ''b'']","[1, 2]","[[''a'', 1], [''b'', 2]]","{ a: 1, b: 2 }"]', '["[''a'', ''b'']","[1, 2]","[[''a'', 1], [''b'', 2]]","{ a: 1, b: 2 }"]', 1, 'Object.values() returns the values of the object''s properties, which are [1, 2].', 'Object.values() возвращает значения свойств объекта, то есть [1, 2].');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (40, 10, 'How do you check if a property exists directly on an object?', 'Как проверить существование свойства непосредственно в объекте?', '["obj.hasProperty(''key'')","''key'' in obj","obj.exists(''key'')","obj.find(''key'')"]', '["obj.hasProperty(''key'')","''key'' in obj","obj.exists(''key'')","obj.find(''key'')"]', 1, 'The ''in'' operator checks if the specified property is in the object or its prototype chain.', 'Оператор ''in'' проверяет наличие указанного свойства в объекте или в его цепочке прототипов.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 10, datetime('now', '-11 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 10, 100, 1, datetime('now', '-11 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (11, 3, 'Destructuring & Spread Operators', 'Деструктуризация и операторы spread', 1, '<h2>Destructuring & Spread Syntax</h2>
<p>ES6 introduced destructuring and the spread/rest operator (<code>...</code>) to simplify working with arrays and objects.</p>
<h3>Destructuring</h3>
<p>Destructuring allows you to unpack values from arrays, or properties from objects, into distinct variables in a single step.</p>
<pre><code>const coordinates = [10, 20];
const [x, y] = coordinates;

const profile = { name: "John", age: 30 };
const { name, age } = profile;
</code></pre>
<h3>Spread Operator</h3>
<p>The spread operator (<code>...</code>) allows iterable values to be expanded in places where zero or more arguments or elements are expected. It is useful for copying or merging arrays and objects.</p>
<pre><code>const arr1 = [1, 2];
const arr2 = [...arr1, 3, 4]; // [1, 2, 3, 4]
</code></pre>', '<h2>Деструктуризация и синтаксис spread</h2>
<p>В ES6 были введены деструктуризация и оператор spread/rest (<code>...</code>) для упрощения работы с массивами и объектами.</p>
<h3>Деструктуризация</h3>
<p>Деструктуризация позволяет извлекать значения из массивов или свойства из объектов в отдельные переменные за один шаг.</p>
<pre><code>const coordinates = [10, 20];
const [x, y] = coordinates;

const profile = { name: "John", age: 30 };
const { name, age } = profile;
</code></pre>
<h3>Оператор spread</h3>
<p>Оператор spread (<code>...</code>) позволяет расширять итерируемые значения там, где ожидается ноль или более аргументов или элементов. Это полезно для копирования или слияния массивов и объектов.</p>
<pre><code>const arr1 = [1, 2];
const arr2 = [...arr1, 3, 4]; // [1, 2, 3, 4]
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (41, 11, 'Which operator is represented by three consecutive dots (...) in JavaScript?', 'Какой оператор представлен тремя последовательными точками (...) в JavaScript?', '["Rest/Spread operator","Elision operator","Concat operator","Iterative operator"]', '["Оператор rest/spread","Оператор пропуска (elision)","Оператор конкатенации","Итеративный оператор"]', 0, 'The triple dot syntax is the spread or rest operator, depending on where and how it is applied.', 'Синтаксис с тремя точками является оператором spread или rest в зависимости от того, где и как он применяется.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (42, 11, 'What is the output of destructuring: const { a, b } = { a: 5 }? What is ''b''?', 'Каков результат деструктуризации: const { a, b } = { a: 5 }? Чему равно ''b''?', '["null","undefined","ReferenceError","0"]', '["null","undefined","ReferenceError","0"]', 1, 'Destructuring a property that doesn''t exist on the object assigns undefined to the variable.', 'Деструктуризация свойства, которого не существует в объекте, присваивает переменной значение undefined.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (43, 11, 'How do you merge two objects, obj1 and obj2, into a new object using the spread operator?', 'Как объединить два объекта, obj1 и obj2, в новый объект с помощью оператора spread?', '["const newObj = obj1 + obj2;","const newObj = {...obj1, ...obj2};","const newObj = [obj1, obj2];","const newObj = merge(obj1, obj2);"]', '["const newObj = obj1 + obj2;","const newObj = {...obj1, ...obj2};","const newObj = [obj1, obj2];","const newObj = merge(obj1, obj2);"]', 1, 'Spreading both objects inside curly braces merges their properties into a new object.', 'Развертывание (spreading) обоих объектов внутри фигурных скобок объединяет их свойства в новый объект.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (44, 11, 'What is the ''rest'' parameter syntax in functions?', 'Что представляет собой синтаксис параметров ''rest'' в функциях?', '["It pauses function execution.","It gathers remaining arguments into an array.","It acts as a return keyword.","It resets function variables."]', '["Он приостанавливает выполнение функции.","Он собирает оставшиеся аргументы в массив.","Он действует как ключевое слово return.","Он сбрасывает переменные функции."]', 1, 'When used in function parameter definitions, ... gathers all remaining arguments into a standard JS array.', 'При использовании в параметрах функции синтаксис ... собирает все оставшиеся аргументы в стандартный массив JavaScript.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 11, datetime('now', '-10 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 11, 100, 1, datetime('now', '-10 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (12, 3, 'Value vs Reference Copying', 'Копирование по значению против копирования по ссылке', 1, '<h2>References and Memory in JavaScript</h2>
<p>Understanding how JavaScript copies variables is critical to avoiding unintended side-effects in state management.</p>
<h3>Copying by Value</h3>
<p>Primitive values are stored directly in the memory location associated with the variable. When you copy a primitive, the value is duplicated.</p>
<pre><code>let a = 10;
let b = a; // b gets a copy of 10
b = 20;    // a is still 10
</code></pre>
<h3>Copying by Reference</h3>
<p>Objects are stored in a heap, and variables hold a reference to that location in memory. When you copy an object, you are copying the reference, not the actual object. Modifying the copy changes the original object.</p>
<pre><code>let obj1 = { name: "Alice" };
let obj2 = obj1; // both point to the same object
obj2.name = "Bob";
console.log(obj1.name); // "Bob"
</code></pre>
<h3>Shallow vs Deep Copy</h3>
<ul>
    <li><strong>Shallow Copy:</strong> Copies the first level of keys (using spread <code>{...obj}</code> or <code>Object.assign()</code>). Nested objects are still referenced.</li>
    <li><strong>Deep Copy:</strong> Recursively copies all levels (using <code>structuredClone()</code> or <code>JSON.parse(JSON.stringify())</code>).</li>
</ul>', '<h2>Ссылки и память в JavaScript</h2>
<p>Понимание того, как JavaScript копирует переменные, имеет критическое значение для предотвращения нежелательных побочных эффектов при управлении состоянием.</p>
<h3>Копирование по значению</h3>
<p>Примитивные значения хранятся непосредственно в ячейке памяти, связанной с переменной. При копировании примитива значение дублируется.</p>
<pre><code>let a = 10;
let b = a; // b получает копию значения 10
b = 20;    // a все еще равно 10
</code></pre>
<h3>Копирование по ссылке</h3>
<p>Объекты хранятся в куче (heap), а переменные содержат ссылку на это место в памяти. При копировании объекта вы копируете ссылку, а не сам объект. Изменение копии меняет исходный объект.</p>
<pre><code>let obj1 = { name: "Alice" };
let obj2 = obj1; // оба указывают на один и тот же объект
obj2.name = "Bob";
console.log(obj1.name); // "Bob"
</code></pre>
<h3>Поверхностное против глубокого копирования</h3>
<ul>
    <li><strong>Поверхностное копирование (Shallow Copy):</strong> Копирует свойства первого уровня (с использованием оператора spread <code>{...obj}</code> или <code>Object.assign()</code>). Вложенные объекты все еще передаются по ссылке.</li>
    <li><strong>Глубокое копирование (Deep Copy):</strong> Рекурсивно копирует все уровни вложенности (с использованием <code>structuredClone()</code> или <code>JSON.parse(JSON.stringify())</code>).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (45, 12, 'What happens when you copy an object variable (let b = a)?', 'Что происходит при копировании переменной объекта (let b = a)?', '["A complete deep copy is created.","A shallow copy is created.","The variable ''b'' receives a reference pointing to the same object in memory.","It throws a compiler warning."]', '["Создается полная глубокая копия.","Создается поверхностная копия.","Переменная ''b'' получает ссылку, указывающую на тот же объект в памяти.","Выводится предупреждение компилятора."]', 2, 'Object variables store memory references, so copying the variable copies the address, not the object data.', 'Переменные типа объект хранят ссылки на память, поэтому копирование переменной копирует адрес, а не данные самого объекта.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (46, 12, 'Which function performs a deep copy of an object native to modern JavaScript?', 'Какая встроенная функция выполняет глубокое копирование объекта в современном JavaScript?', '["Object.assign()","Spread operator ({...obj})","structuredClone()","Object.freeze()"]', '["Object.assign()","Оператор spread ({...obj})","structuredClone()","Object.freeze()"]', 2, 'structuredClone() is the built-in modern API to safely deep-copy objects and nested structures.', 'structuredClone() — это встроенный современный API для безопасного глубокого копирования объектов и вложенных структур.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (47, 12, 'Why does altering obj2.key change obj1.key if obj2 was defined as obj2 = obj1?', 'Почему изменение obj2.key меняет obj1.key, если объект obj2 был определен как obj2 = obj1?', '["Because they share the same memory reference.","Because JS automatically updates all variables.","Because object properties are global.","Because let variables are mutable by definition."]', '["Потому что они разделяют одну и ту же ссылку на память.","Потому что JavaScript автоматически обновляет все переменные.","Потому что свойства объектов являются глобальными.","Потому что переменные let по определению изменяемы."]', 0, 'Both variables reference the exact same memory address. Any changes made through either variable alter the shared target.', 'Обе переменные ссылаются на один и тот же адрес в памяти. Любые изменения, внесенные через одну из переменных, изменяют общий целевой объект.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (48, 12, 'Which values are copied by value in JavaScript?', 'Какие значения в JavaScript копируются по значению?', '["Arrays","Objects","Primitives","Functions"]', '["Массивы","Объекты","Примитивные типы","Функции"]', 2, 'Primitives are stored directly on the stack and duplicated entirely when copied.', 'Примитивные типы хранятся непосредственно в стеке и при копировании дублируются целиком.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 12, datetime('now', '-9 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 12, 100, 1, datetime('now', '-9 days'));

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (4, 1, 'Module 4: DOM Manipulation', 'Модуль 4: Манипуляции с DOM', 4);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (13, 4, 'Selecting Elements in the DOM', 'Выбор элементов в DOM', 1, '<h2>Interacting with the Document Object Model</h2>
<p>The DOM is a programming interface for web documents. It represents the page as a structured node tree, allowing JavaScript to modify structure, style, and content.</p>
<h3>Query Selector APIs</h3>
<p>Modern JavaScript uses two primary methods to query elements from the DOM:</p>
<ul>
    <li><code>document.querySelector(selector)</code>: Returns the <strong>first</strong> element that matches the specified CSS selector.</li>
    <li><code>document.querySelectorAll(selector)</code>: Returns a static <code>NodeList</code> containing <strong>all</strong> elements matching the CSS selector.</li>
</ul>
<pre><code>const mainTitle = document.querySelector("#title");
const listItems = document.querySelectorAll(".item");
</code></pre>
<h3>Legacy Selectors</h3>
<p>Methods like <code>document.getElementById()</code> or <code>document.getElementsByClassName()</code> return live collections and are specific to single attributes.</p>', '<h2>Взаимодействие с Document Object Model</h2>
<p>DOM — это программный интерфейс для веб-документов. Он представляет страницу в виде структурированного дерева узлов, позволяя JavaScript изменять структуру, стили и контент.</p>
<h3>Интерфейсы querySelector</h3>
<p>В современном JavaScript используются два основных метода для выборки элементов из DOM:</p>
<ul>
    <li><code>document.querySelector(selector)</code>: Возвращает <strong>первый</strong> элемент, соответствующий указанному CSS-селектору.</li>
    <li><code>document.querySelectorAll(selector)</code>: Возвращает статичную коллекцию <code>NodeList</code>, содержащую <strong>все</strong> элементы, соответствующие CSS-селектору.</li>
</ul>
<pre><code>const mainTitle = document.querySelector("#title");
const listItems = document.querySelectorAll(".item");
</code></pre>
<h3>Устаревшие селекторы</h3>
<p>Методы вроде <code>document.getElementById()</code> или <code>document.getElementsByClassName()</code> возвращают «живые» коллекции и ограничены поиском только по одному конкретному атрибуту.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (49, 13, 'Which method returns the first element matching a specified CSS selector?', 'Какой метод возвращает первый элемент, соответствующий указанному CSS-селектору?', '["document.getElementById","document.querySelectorAll","document.querySelector","document.getElementsByTagName"]', '["document.getElementById","document.querySelectorAll","document.querySelector","document.getElementsByTagName"]', 2, 'document.querySelector() scans the DOM and returns the first element that satisfies the CSS selector query.', 'document.querySelector() сканирует DOM и возвращает первый элемент, соответствующий запросу CSS-селектора.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (50, 13, 'What does document.querySelectorAll() return?', 'Что возвращает метод document.querySelectorAll()?', '["An array","A live HTMLCollection","A static NodeList","A single DOM Node"]', '["Массив","«Живую» коллекцию HTMLCollection","Статичную коллекцию NodeList","Один узел DOM Node"]', 2, 'It returns a static NodeList of all matching elements, which supports methods like forEach.', 'Он возвращает статичную коллекцию NodeList всех подходящих элементов, которая поддерживает такие методы, как для каждого (forEach).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (51, 13, 'How do you select an element with the ID ''header'' using querySelector?', 'Как выбрать элемент с идентификатором ID ''header'' с помощью querySelector?', '["document.querySelector(''.header'')","document.querySelector(''header'')","document.querySelector(''#header'')","document.querySelector(''@header'')"]', '["document.querySelector(''.header'')","document.querySelector(''header'')","document.querySelector(''#header'')","document.querySelector(''@header'')"]', 2, 'IDs in CSS selectors are prefixed with a hash mark (#).', 'Идентификаторы (ID) в CSS-селекторах предваряются символом решетки (#).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (52, 13, 'Is a NodeList a real JavaScript Array?', 'Является ли NodeList настоящим массивом JavaScript Array?', '["Yes, it has all Array methods.","No, it is a separate collection, though it has forEach.","Yes, but only in Google Chrome.","No, it is an Object with no helper methods."]', '["Да, у него есть все методы массивов.","Нет, это отдельная коллекция, хотя у нее есть метод forEach.","Да, но только в Google Chrome.","Нет, это объект без вспомогательных методов."]', 1, 'NodeLists are array-like lists, but they lack methods like map or filter, requiring conversion to an array to use them.', 'Коллекции NodeList подобны массивам, но у них нет таких методов, как map или filter, поэтому для их использования требуется преобразование в массив.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 13, datetime('now', '-8 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 13, 100, 1, datetime('now', '-8 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (14, 4, 'Modifying Elements & Attributes', 'Изменение элементов и атрибутов', 1, '<h2>Updating Content and Styling</h2>
<p>Once you select an element, you can modify its content, classes, styles, and attributes.</p>
<h3>Content Methods</h3>
<ul>
    <li><code>textContent</code>: Sets or returns the plain text content of a node. Safer to use as it prevents HTML injection.</li>
    <li><code>innerHTML</code>: Sets or returns the HTML content. Care must be taken to avoid Cross-Site Scripting (XSS) attacks.</li>
</ul>
<h3>Class Management</h3>
<p>The <code>classList</code> object makes managing CSS classes clean:</p>
<pre><code>const el = document.querySelector(".btn");
el.classList.add("active");
el.classList.remove("hidden");
el.classList.toggle("selected");
</code></pre>
<h3>Attributes</h3>
<p>Use <code>getAttribute()</code>, <code>setAttribute()</code>, and <code>removeAttribute()</code> to update properties on the tag.</p>', '<h2>Обновление контента и стилей</h2>
<p>После выбора элемента вы можете изменять его содержимое, классы, стили и атрибуты.</p>
<h3>Методы работы с контентом</h3>
<ul>
    <li><code>textContent</code>: Задает или возвращает обычный текстовый контент узла. Безопаснее в использовании, так как предотвращает HTML-инъекции.</li>
    <li><code>innerHTML</code>: Задает или возвращает HTML-контент. Требует осторожности для избежания XSS-атак (межсайтового скриптинга).</li>
</ul>
<h3>Управление классами</h3>
<p>Объект <code>classList</code> делает управление классами CSS чистым и удобным:</p>
<pre><code>const el = document.querySelector(".btn");
el.classList.add("active");
el.classList.remove("hidden");
el.classList.toggle("selected");
</code></pre>
<h3>Атрибуты</h3>
<p>Используйте <code>getAttribute()</code>, <code>setAttribute()</code> и <code>removeAttribute()</code> для изменения свойств тегов.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (53, 14, 'Which property is the safest way to update plain text content without risking XSS injections?', 'Какое свойство является наиболее безопасным способом обновления обычного текста без риска XSS-инъекций?', '["innerHTML","textContent","innerText","value"]', '["innerHTML","textContent","innerText","value"]', 1, 'textContent treats text as plain data, auto-escaping any HTML entities to prevent malicious scripts from running.', 'textContent обрабатывает текст как обычные данные, автоматически экранируя любые HTML-сущности для предотвращения запуска вредоносных скриптов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (54, 14, 'How do you add a class named ''active'' to a selected element ''btn''?', 'Как добавить класс с именем ''active'' к выбранному элементу ''btn''?', '["btn.class = ''active''","btn.classList.add(''active'')","btn.addClass(''active'')","btn.className += ''active''"]', '["btn.class = ''active''","btn.classList.add(''active'')","btn.addClass(''active'')","btn.className += ''active''"]', 1, 'btn.classList.add() is the standard and cleanest API to append a class to an element''s class list.', 'btn.classList.add() — это стандартный и наиболее чистый API для добавления класса в список классов элемента.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (55, 14, 'Which method is used to dynamically update an attribute like ''src'' or ''href''?', 'Какой метод используется для динамического обновления атрибутов вроде ''src'' или ''href''?', '["btn.setAttribute()","btn.changeAttribute()","btn.style.src = ...","btn.update()"]', '["btn.setAttribute()","btn.changeAttribute()","btn.style.src = ...","btn.update()"]', 0, 'setAttribute(name, value) assigns the value to the specified attribute, creating it if it doesn''t exist.', 'setAttribute(name, value) присваивает значение указанному атрибуту, создавая его, если он не существует.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (56, 14, 'What is classList.toggle() used for?', 'Для чего используется classList.toggle()?', '["Adding a class to an element","Removing a class from an element","Adding a class if it is missing, or removing it if it is present","Checking if a class exists on the element"]', '["Добавление класса к элементу","Удаление класса у элемента","Добавление класса, если он отсутствует, или его удаление, если он присутствует","Проверка существования класса на элементе"]', 2, 'toggle() switches the presence of a class: if it exists, it is removed; if it doesn''t, it is added.', 'toggle() переключает наличие класса: если он есть, он удаляется; если его нет, он добавляется.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 14, datetime('now', '-7 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 14, 100, 1, datetime('now', '-7 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (15, 4, 'Handling Events & Event Bubbling', 'Обработка событий и всплытие событий', 1, '<h2>Interactive Web Events</h2>
<p>Events represent actions that occur in the browser, such as a user clicking a button, pressing a key, or submitting a form.</p>
<h3>Event Listeners</h3>
<p>The standard method to register an event handler is <code>addEventListener()</code>:</p>
<pre><code>const button = document.querySelector("button");
button.addEventListener("click", (event) => {
  console.log("Button clicked!");
});
</code></pre>
<h3>Event Flow: Bubbling vs Capturing</h3>
<p>When an event happens on an element, it first runs the handlers on it, then on its parent, then all the way up on other ancestors. This process is called <strong>bubbling</strong>.
You can stop this propagation using <code>event.stopPropagation()</code>.</p>
<h3>Preventing Defaults</h3>
<p>Use <code>event.preventDefault()</code> to cancel the default browser behavior, such as preventing a form from submitting and reloading the page.</p>', '<h2>Интерактивные веб-события</h2>
<p>События представляют собой действия, происходящие в браузере, такие как клик пользователя по кнопке, нажатие клавиши или отправка формы.</p>
<h3>Слушатели событий (Event Listeners)</h3>
<p>Стандартным методом регистрации обработчика событий является <code>addEventListener()</code>:</p>
<pre><code>const button = document.querySelector("button");
button.addEventListener("click", (event) => {
  console.log("Button clicked!");
});
</code></pre>
<h3>Поток событий: всплытие против перехвата</h3>
<p>Когда событие происходит на элементе, сначала запускаются его обработчики, затем обработчики его родителя, и так далее вверх по дереву предков. Этот процесс называется <strong>всплытием (bubbling)</strong>.
Вы можете остановить это распространение с помощью <code>event.stopPropagation()</code>.</p>
<h3>Предотвращение действий по умолчанию</h3>
<p>Используйте <code>event.preventDefault()</code> для отмены стандартного поведения браузера, например, для предотвращения отправки формы и перезагрузки страницы.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (57, 15, 'What does event.preventDefault() do inside a submit event handler?', 'Что делает event.preventDefault() внутри обработчика события отправки формы (submit)?', '["Cancels the event propagation","Prevents the default browser form submission and page reload","Deletes the form inputs","Submits the data asynchronously automatically"]', '["Отменяет распространение события","Предотвращает отправку формы и перезагрузку страницы браузером по умолчанию","Удаляет введенные в форму данные","Автоматически отправляет данные асинхронно"]', 1, 'preventDefault() blocks the default action associated with the event (e.g. form reload, link click navigation).', 'preventDefault() блокирует стандартное действие, связанное с событием (например, перезагрузку при отправке формы, переход по ссылке).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (58, 15, 'What is event bubbling?', 'Что такое всплытие событий (event bubbling)?', '["Events propagating from the target element upwards through its parents","Events executing in alphabetical order","Events triggering from document down to target","A rendering bug in CSS transitions"]', '["Распространение событий от целевого элемента вверх через его родителей","Выполнение событий в алфавитном порядке","Запуск событий от документа вниз к целевому элементу","Баг рендеринга в CSS-переходах"]', 0, 'Event bubbling refers to the sequence where an event bubble-upwards from the inner target to outer ancestors.', 'Всплытие событий относится к последовательности, при которой событие поднимается вверх от внутреннего целевого элемента к его внешним предкам.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (59, 15, 'Which method stops an event from bubbling up the DOM tree?', 'Какой метод останавливает всплытие события вверх по дереву DOM?', '["event.preventDefault()","event.stopPropagation()","event.stop()","event.cancel()"]', '["event.preventDefault()","event.stopPropagation()","event.stop()","event.cancel()"]', 1, 'stopPropagation() stops the event from propagating further up the scope hierarchy.', 'stopPropagation() останавливает дальнейшее распространение события вверх по иерархии областей видимости.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (60, 15, 'How do you listen to a click event on an element?', 'Как отслеживать событие клика (click) на элементе?', '["el.onclickListener()","el.addEventListener(''click'', handler)","el.attachEvent(''click'')","el.on(''click'', handler)"]', '["el.onclickListener()","el.addEventListener(''click'', handler)","el.attachEvent(''click'')","el.on(''click'', handler)"]', 1, 'addEventListener(''click'', callback) is the standard method to handle browser events.', 'addEventListener(''click'', callback) — это стандартный метод обработки событий в браузере.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 15, datetime('now', '-6 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 15, 100, 1, datetime('now', '-6 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (16, 4, 'Dynamic DOM Manipulation (Create/Delete Nodes)', 'Динамические манипуляции с DOM (создание и удаление узлов)', 1, '<h2>Dynamic Web Interfaces</h2>
<p>To build dynamic single-page applications, you must be able to create, append, and remove elements from the page dynamically.</p>
<h3>Creating Elements</h3>
<p>Use <code>document.createElement(tagName)</code> to instantiate a new DOM element in memory. Once created, you can configure its classes, content, and attributes.</p>
<pre><code>const newDiv = document.createElement("div");
newDiv.textContent = "Hello world";
</code></pre>
<h3>Appending Elements</h3>
<p>Use <code>appendChild()</code> or <code>append()</code> to insert the created node into the DOM tree.</p>
<pre><code>const container = document.querySelector("#container");
container.appendChild(newDiv);
</code></pre>
<h3>Removing Elements</h3>
<p>Modern JavaScript uses <code>element.remove()</code> to remove an element directly, or <code>parentElement.removeChild(childElement)</code> in legacy scripts.</p>', '<h2>Динамические веб-интерфейсы</h2>
<p>Чтобы создавать динамические одностраничные приложения, вы должны уметь динамически создавать, добавлять и удалять элементы со страницы.</p>
<h3>Создание элементов</h3>
<p>Используйте <code>document.createElement(tagName)</code> для создания нового элемента DOM в памяти. После создания вы можете настроить его классы, содержимое и атрибуты.</p>
<pre><code>const newDiv = document.createElement("div");
newDiv.textContent = "Hello world";
</code></pre>
<h3>Добавление элементов</h3>
<p>Используйте <code>appendChild()</code> или <code>append()</code> для вставки созданного узла в дерево DOM.</p>
<pre><code>const container = document.querySelector("#container");
container.appendChild(newDiv);
</code></pre>
<h3>Удаление элементов</h3>
<p>В современном JavaScript используется <code>element.remove()</code> для удаления элемента напрямую или <code>parentElement.removeChild(childElement)</code> в устаревших скриптах.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (61, 16, 'Which method creates a new HTML element node in memory?', 'Какой метод создает новый узел HTML-элемента в памяти?', '["document.newElement()","document.createElement()","document.makeElement()","document.initNode()"]', '["document.newElement()","document.createElement()","document.makeElement()","document.initNode()"]', 1, 'document.createElement(tagName) instantiates a new element node matching the specified tag.', 'document.createElement(tagName) создает новый узел элемента, соответствующий указанному тегу.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (62, 16, 'How do you insert an element as the last child of a parent node?', 'Как вставить элемент в качестве последнего дочернего элемента родительского узла?', '["parent.insert(child)","parent.appendChild(child)","parent.prepend(child)","parent.push(child)"]', '["parent.insert(child)","parent.appendChild(child)","parent.prepend(child)","parent.push(child)"]', 1, 'appendChild() adds the node to the end of the children list of the parent.', 'appendChild() добавляет узел в конец списка дочерних элементов родителя.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (63, 16, 'How do you remove a selected element ''el'' from the document in modern browsers?', 'Как удалить выбранный элемент ''el'' из документа в современных браузерах?', '["el.delete()","el.remove()","document.remove(el)","el.parentNode.delete(el)"]', '["el.delete()","el.remove()","document.remove(el)","el.parentNode.delete(el)"]', 1, 'The modern .remove() method directly deletes the element from the DOM tree.', 'Современный метод .remove() напрямую удаляет элемент из дерева DOM.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (64, 16, 'What is the difference between append() and appendChild()?', 'В чем разница между методами append() и appendChild()?', '["append() allows you to append multiple items and string text directly, whereas appendChild() only accepts a single Node object.","append() is recursive; appendChild() is not.","appendChild() returns a promise; append() is synchronous.","There is no difference."]', '["append() позволяет добавлять несколько элементов и строку текста напрямую, тогда как appendChild() принимает только один объект Node.","append() является рекурсивным; appendChild() — нет.","appendChild() возвращает промис; append() выполняется синхронно.","Разницы нет."]', 0, 'append() is a modern utility that accepts both strings and multiple nodes, while appendChild() only accepts one Node.', 'append() — это современная утилита, которая принимает как строки, так и несколько узлов, тогда как appendChild() принимает только один узел Node.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 16, datetime('now', '-5 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 16, 100, 1, datetime('now', '-5 days'));

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (5, 1, 'Module 5: Async JavaScript', 'Модуль 5: Асинхронный JavaScript', 5);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (17, 5, 'Callbacks & Async Code Flows', 'Коллбэки и асинхронные потоки кода', 1, '<h2>Understanding Asynchronous JavaScript</h2>
<p>JavaScript is a single-threaded language, meaning it executes one command at a time. To perform time-consuming tasks (like network requests, timers, or file reading) without freezing the UI, it relies on asynchronous code execution.</p>
<h3>Callbacks</h3>
<p>A callback is a function passed as an argument to another function, which is then invoked inside the outer function to complete an action. Callbacks were the original mechanism for handling asynchronous operations.</p>
<pre><code>function fetchData(callback) {
  setTimeout(() => {
    callback("Data loaded!");
  }, 1000);
}
fetchData((data) => {
  console.log(data);
});
</code></pre>
<h3>Callback Hell</h3>
<p>When multiple asynchronous actions depend on one another, callbacks can nest deeply inside other callbacks, making code hard to read and debug. This is colloquially known as "Callback Hell" or the "Pyramid of Doom."</p>', '<h2>Понимание асинхронного JavaScript</h2>
<p>JavaScript является однопоточным языком, то есть выполняет одну инструкцию за раз. Для выполнения ресурсоемких задач (таких как сетевые запросы, таймеры или чтение файлов) без зависания интерфейса он опирается на асинхронное выполнение кода.</p>
<h3>Функции обратного вызова (коллбэки)</h3>
<p>Коллбэк — это функция, переданная в качестве аргумента другой функции, которая затем вызывается внутри внешней функции для завершения какого-либо действия. Коллбэки были исходным механизмом обработки асинхронных операций.</p>
<pre><code>function fetchData(callback) {
  setTimeout(() => {
    callback("Data loaded!");
  }, 1000);
}
fetchData((data) => {
  console.log(data);
});
</code></pre>
<h3>Callback Hell</h3>
<p>Когда несколько асинхронных действий зависят друг от друга, колллбэки могут глубоко вкладываться друг в друга, что делает код трудным для чтения и отладки. Это явление называют «адскими коллбэками» (Callback Hell) или «пирамидой гибели» (Pyramid of Doom).</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (65, 17, 'What is a callback function?', 'Что такое функция обратного вызова (коллбэк)?', '["A function that calls itself recursively","A function passed as an argument to another function to be executed later","A system function that handles background threads","A method to cancel a promise"]', '["Функция, которая рекурсивно вызывает сама себя","Функция, переданная в качестве аргумента другой функции для последующего выполнения","Системная функция, управляющая фоновыми потоками","Метод для отмены промиса"]', 1, 'Callbacks are functions passed to other operations, designed to execute once that operation has completed.', 'Коллбэки — это функции, передаваемые другим операциям и предназначенные для выполнения после завершения этих операций.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (66, 17, 'Why is ''Callback Hell'' problematic?', 'Почему «адские коллбэки» (Callback Hell) являются проблемой?', '["It slows down script compilation.","It makes the call stack overflow.","It makes code deeply nested, unreadable, and hard to maintain.","It blocks the main UI thread."]', '["Это замедляет компиляцию скриптов.","Это переполняет стек вызовов.","Это делает код глубоко вложенным, нечитаемым и сложным в поддержке.","Это блокирует основной поток интерфейса."]', 2, 'Deeply nested callbacks are complex to follow, debug, and error-handle correctly.', 'Глубоко вложенные коллбэки сложны для понимания, отладки и правильной обработки ошибок.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (67, 17, 'Is JavaScript inherently multi-threaded?', 'Является ли JavaScript по своей природе многопоточным?', '["Yes, it runs on multiple CPU cores by default.","No, it is single-threaded and executes one statement at a time.","Only when running inside Node.js.","Only when using asynchronous timers."]', '["Да, по умолчанию он работает на нескольких ядрах процессора.","Нет, он однопоточный и выполняет одну инструкцию за раз.","Только при работе в Node.js.","Только при использовании асинхронных таймеров."]', 1, 'JavaScript is single-threaded, executing script instructions sequentially on a single main thread/call-stack.', 'JavaScript является однопоточным, выполняя инструкции скрипта последовательно в одном основном потоке / стеке вызовов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (68, 17, 'Which Web API function is commonly used to simulate asynchronous delay in JS?', 'Какая функция Web API обычно используется для имитации асинхронной задержки в JS?', '["setInterval","sleep","setTimeout","delay"]', '["setInterval","sleep","setTimeout","delay"]', 2, 'setTimeout executes a callback after a specified duration in milliseconds has elapsed.', 'setTimeout вызывает коллбэк по истечении указанного времени в миллисекундах.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 17, datetime('now', '-4 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 17, 100, 1, datetime('now', '-4 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (18, 5, 'Working with Promises', 'Работа с промисами', 1, '<h2>Understanding Promises</h2>
<p>Promises were introduced in ES6 to provide a cleaner alternative to callbacks for handling asynchronous actions.</p>
<h3>States of a Promise</h3>
<p>A Promise represents the eventual completion (or failure) of an asynchronous operation and its resulting value. It exists in one of three states:</p>
<ol>
    <li><strong>Pending:</strong> Initial state, neither fulfilled nor rejected.</li>
    <li><strong>Fulfilled:</strong> The operation completed successfully.</li>
    <li><strong>Rejected:</strong> The operation failed with an error.</li>
</ol>
<h3>Chaining Promises</h3>
<p>Promises use the <code>.then()</code> method to handle success, <code>.catch()</code> to handle errors, and <code>.finally()</code> to execute code regardless of the outcome. You can chain multiple <code>.then()</code> calls to serialize async actions cleanly.</p>
<pre><code>fetchData()
  .then(result => processResult(result))
  .then(finalResult => console.log(finalResult))
  .catch(error => console.error(error));
</code></pre>', '<h2>Понимание промисов</h2>
<p>Промисы были введены в ES6, чтобы предоставить более чистую альтернативу коллбэкам для работы с асинхронными действиями.</p>
<h3>Состояния промиса</h3>
<p>Промис (Promise) представляет собой результат (или ошибку) асинхронной операции, который будет получен в будущем. Промис может находиться в одном из трех состояний:</p>
<ol>
    <li><strong>Pending (ожидание):</strong> Начальное состояние, когда операция еще не завершена успешно и не отклонена.</li>
    <li><strong>Fulfilled (выполнено):</strong> Операция успешно завершилась.</li>
    <li><strong>Rejected (отклонено):</strong> Операция завершилась ошибкой.</li>
</ol>
<h3>Цепочки промисов</h3>
<p>Промисы используют метод <code>.then()</code> для обработки успешного завершения, <code>.catch()</code> для обработки ошибок и <code>.finally()</code> для выполнения кода независимо от результата. Вы можете выстраивать цепочки из нескольких вызовов <code>.then()</code> для последовательного выполнения асинхронных действий.</p>
<pre><code>fetchData()
  .then(result => processResult(result))
  .then(finalResult => console.log(finalResult))
  .catch(error => console.error(error));
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (69, 18, 'What are the three possible states of a Promise?', 'Каковы три возможных состояния промиса (Promise)?', '["Starting, Running, Finished","Active, Idle, Complete","Pending, Fulfilled, Rejected","Init, Resolve, Reject"]', '["Starting, Running, Finished","Active, Idle, Complete","Pending, Fulfilled, Rejected","Init, Resolve, Reject"]', 2, 'A Promise is pending initially, and eventually settles to either fulfilled (success) or rejected (failure).', 'Изначально промис находится в состоянии ожидания (pending), а затем переходит в выполненное (fulfilled) или отклоненное (rejected) состояние.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (70, 18, 'Which method is used to handle error rejection in a Promise chain?', 'Какой метод используется для обработки ошибок в цепочке промисов?', '["then()","catch()","finally()","reject()"]', '["then()","catch()","finally()","reject()"]', 1, 'catch() catches any rejection errors that propagate down the Promise chain.', 'catch() перехватывает любые ошибки отклонения промисов, которые передаются вниз по цепочке.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (71, 18, 'What does Promise.all() do?', 'Что делает метод Promise.all()?', '["Runs all promises sequentially","Returns a promise that resolves only after all input promises have resolved","Rejects if any promise takes too long","Converts all callbacks to promises"]', '["Запускает все промисы последовательно","Возвращает один промис, который выполняется только после того, как все переданные промисы завершатся успешно","Отклоняет операцию, если какой-то промис выполняется слишком долго","Преобразует все коллбэки в промисы"]', 1, 'Promise.all() accepts an iterable of promises and resolves when all resolve, or rejects immediately if any reject.', 'Promise.all() принимает итерируемый список промисов и завершается успешно, когда они все выполнены, или отклоняется сразу же, как только один из них отклонен.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (72, 18, 'Can a settled (fulfilled or rejected) promise change its state?', 'Может ли завершенный (выполненный или отклоненный) промис изменить свое состояние?', '["Yes, if you call resolve again.","Yes, if an error is thrown.","No, once settled it becomes immutable.","Only in asynchronous intervals."]', '["Да, если вызвать resolve снова.","Да, если выброшена ошибка.","Нет, после завершения его состояние становится неизменяемым.","Только в асинхронных интервалах."]', 2, 'Once a Promise is resolved or rejected, its state and value are fixed and cannot be changed.', 'Как только промис выполнен или отклонен, его состояние и значение фиксируются и не могут быть изменены.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 18, datetime('now', '-3 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 18, 100, 1, datetime('now', '-3 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (19, 5, 'Async/Await & Error Handling', 'Async/Await и обработка ошибок', 1, '<h2>Syntax Sugar: Async & Await</h2>
<p>Introduced in ES2017, the <code>async</code> and <code>await</code> keywords make asynchronous code look and behave more like synchronous code, greatly improving readability.</p>
<h3>async</h3>
<p>Adding the <code>async</code> keyword before a function name ensures that the function always returns a Promise. If the function returns a non-promise value, JS automatically wraps it in a resolved Promise.</p>
<h3>await</h3>
<p>The <code>await</code> keyword can only be used inside <code>async</code> functions. It pauses execution of the async function until the awaited Promise resolves or rejects.</p>
<pre><code>async function getUserData() {
  try {
    const response = await fetch(''/api/user'');
    const data = await response.json();
    console.log(data);
  } catch (error) {
    console.error("An error occurred:", error);
  }
}
</code></pre>
<h3>Error Handling</h3>
<p>Instead of <code>.catch()</code>, you wrap your <code>await</code> code in standard <code>try...catch</code> blocks, just like in synchronous programming.</p>', '<h2>Синтаксический сахар: Async и Await</h2>
<p>Введенные в ES2017 ключевые слова <code>async</code> и <code>await</code> делают асинхронный код визуально и функционально похожим на синхронный, значительно повышая читаемость.</p>
<h3>async</h3>
<p>Добавление ключевого слова <code>async</code> перед именем функции гарантирует, что функция всегда будет возвращать промис. Если функция возвращает обычное значение, JavaScript автоматически оборачивает его в выполненный промис.</p>
<h3>await</h3>
<p>Ключевое слово <code>await</code> может использоваться только внутри функций <code>async</code>. Оно приостанавливает выполнение асинхронной функции до тех пор, пока ожидаемый промис не будет выполнен или отклонен.</p>
<pre><code>async function getUserData() {
  try {
    const response = await fetch(''/api/user'');
    const data = await response.json();
    console.log(data);
  } catch (error) {
    console.error("An error occurred:", error);
  }
}
</code></pre>
<h3>Обработка ошибок</h3>
<p>Вместо использования <code>.catch()</code> вы оборачиваете код с <code>await</code> в стандартные блоки <code>try...catch</code>, точно так же, как в синхронном программировании.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (73, 19, 'Where can the ''await'' keyword be used in JavaScript?', 'Где в JavaScript можно использовать ключевое слово ''await''?', '["In any function or global scope","Only inside functions marked with ''async''","Only in class constructors","Inside any loop"]', '["В любой функции или глобальной области видимости","Только внутри функций, помеченных как ''async''","Только в конструкторах классов","Внутри любого цикла"]', 1, 'await is syntax-restricted and can only be used inside functions declared with the async keyword (or as top-level await in modern modules).', 'Использование await ограничено синтаксисом: оно может применяться только внутри функций, объявленных с ключевым словом async (или как top-level await в современных модулях).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (74, 19, 'What does an ''async'' function always return?', 'Что всегда возвращает функция с ключевым словом ''async''?', '["An object","A promise","undefined","A generator"]', '["Объект","Промис","undefined","Генератор"]', 1, 'Async functions return a Promise by design. If you return a value, it is wrapped in a Promise.', 'Функции async по умолчанию возвращают промис. Если вы возвращаете обычное значение, оно оборачивается в промис.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (75, 19, 'How should you handle errors in code using async/await?', 'Как следует обрабатывать ошибки в коде, использующем async/await?', '["Using .catch() attached to the variable","Using try...catch blocks around the code","By checking if the result is null","Errors are auto-ignored"]', '["С помощью .catch(), прикрепленного к переменной","С помощью блоков try...catch вокруг кода","Проверяя, равно ли возвращенное значение значению null","Ошибки автоматически игнорируются"]', 1, 'Wrapping await operations in try...catch blocks allows you to catch and handle promise rejections naturally.', 'Оборачивание операций await в блоки try...catch позволяет естественным образом перехватывать и обрабатывать отклонения промисов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (76, 19, 'What happens to the execution of an async function when it hits an ''await'' line?', 'Что происходит с выполнением асинхронной функции, когда она доходит до строки с ''await''?', '["It blocks the entire browser tab.","It yields/pauses execution of that function until the promise settles.","It runs the rest of the code in the function anyway.","It throws an error."]', '["Это блокирует всю вкладку браузера.","Это приостанавливает выполнение этой функции до тех пор, пока промис не завершится.","Это в любом случае выполняет остальную часть кода в функции.","Это вызывает ошибку."]', 1, 'The function execution is paused at that line, allowing other scripts/events to run on the main thread until the promise settles.', 'Выполнение функции приостанавливается на этой строке, позволяя другим скриптам/событиям выполняться в основном потоке до завершения работы промиса.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 19, datetime('now', '-2 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 19, 100, 1, datetime('now', '-2 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (20, 5, 'Fetching Data via APIs', 'Получение данных через API', 1, '<h2>Communicating with Servers</h2>
<p>Modern applications frequently request data from external APIs. The standard native API for doing this is the <code>Fetch API</code>.</p>
<h3>Basic Fetch Request</h3>
<p><code>fetch()</code> starts a network request and returns a Promise that resolves to a <code>Response</code> object.</p>
<pre><code>fetch(''https://api.github.com/users/octocat'')
  .then(response =&gt; {
    if (!response.ok) {
      throw new Error(''Network response was not ok'');
    }
    return response.json(); // returns a promise resolving to parsed body
  })
  .then(data =&gt; console.log(data))
  .catch(error =&gt; console.error(error));
</code></pre>
<h3>POST Request configuration</h3>
<p>To submit data, configure fetch with a method, headers, and body payload:</p>
<pre><code>fetch(''/api/users'', {
  method: ''POST'',
  headers: { ''Content-Type'': ''application/json'' },
  body: JSON.stringify({ name: ''Bob'' })
});
</code></pre>', '<h2>Взаимодействие с серверами</h2>
<p>Современные приложения часто запрашивают данные из внешних API. Стандартным встроенным API для этого является <code>Fetch API</code>.</p>
<h3>Базовый запрос Fetch</h3>
<p>Метод <code>fetch()</code> запускает сетевой запрос и возвращает промис, который разрешается в объект <code>Response</code>.</p>
<pre><code>fetch(''https://api.github.com/users/octocat'')
  .then(response =&gt; {
    if (!response.ok) {
      throw new Error(''Network response was not ok'');
    }
    return response.json(); // возвращает промис с распарсенным телом ответа
  })
  .then(data =&gt; console.log(data))
  .catch(error =&gt; console.error(error));
</code></pre>
<h3>Конфигурация POST-запроса</h3>
<p>Для отправки данных настройте fetch, указав метод, заголовки и полезную нагрузку тела запроса:</p>
<pre><code>fetch(''/api/users'', {
  method: ''POST'',
  headers: { ''Content-Type'': ''application/json'' },
  body: JSON.stringify({ name: ''Bob'' })
});
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (77, 20, 'What does the fetch() method return?', 'Что возвращает метод fetch()?', '["A JSON object directly","An XML string","A Promise that resolves to a Response object","A boolean status"]', '["Объект JSON напрямую","Строку XML","Промис, который разрешается в объект Response","Логический статус (boolean)"]', 2, 'fetch() returns a Promise. You need to call response.json() or response.text() to extract the payload.', 'fetch() возвращает промис. Вам нужно вызвать response.json() или response.text() для извлечения полезной нагрузки.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (78, 20, 'How do you parse a JSON response payload in a fetch chain?', 'Как распарсить JSON из тела ответа в цепочке fetch?', '["JSON.parse(response)","response.json()","response.body","response.parse()"]', '["JSON.parse(response)","response.json()","response.body","response.parse()"]', 1, 'The response.json() method parses the stream body as JSON, returning a Promise that resolves to the result.', 'Метод response.json() парсит поток тела ответа как JSON, возвращая промис, который разрешается в полученный результат.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (79, 20, 'Does fetch() reject its promise if the server returns a 404 or 500 error code?', 'Отклоняет ли fetch() свой промис, если сервер возвращает код ошибки 404 или 500?', '["Yes, always.","No, it resolves the promise normally, but the response.ok flag will be false.","Only if the method is POST.","Only in Firefox."]', '["Да, всегда.","Нет, он выполняет промис нормально, но флаг response.ok будет равен false.","Только если метод запроса POST.","Только в браузере Firefox."]', 1, 'fetch only rejects on actual network failures or blocked requests, not on HTTP status errors (like 404 or 500).', 'fetch отклоняет промис только при реальных сетевых сбоях или заблокированных запросах, а не при ошибках статуса HTTP (таких как 404 или 500).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (80, 20, 'Which header is used to declare that the request body is JSON?', 'Какой заголовок используется для объявления того, что тело запроса содержит JSON?', '["Accept: text/html","Content-Type: application/json","Authorization: Bearer token","Connection: keep-alive"]', '["Accept: text/html","Content-Type: application/json","Authorization: Bearer token","Connection: keep-alive"]', 1, 'Content-Type: application/json tells the backend API to parse the incoming body payload as JSON.', 'Заголовок Content-Type: application/json сообщает API бэкенда, что входящую полезную нагрузку тела запроса следует парсить как JSON.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 20, datetime('now', '-1 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 20, 100, 1, datetime('now', '-1 days'));

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (6, 2, 'Module 1: Design Thinking', 'Модуль 1: Дизайн-мышление', 1);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (21, 6, 'Introduction to Design Thinking', 'Введение в дизайн-мышление', 1, '<h2>Understanding Design Thinking</h2>
<p>Design Thinking is a human-centered approach to innovation that integrates the needs of people, the possibilities of technology, and the requirements for business success.</p>
<h3>Five Stages of Design Thinking</h3>
<p>The process is iterative and non-linear, consisting of five core stages:</p>
<ol>
    <li><strong>Empathize:</strong> Research your users'' needs to gain a deep understanding of their behaviors and challenges.</li>
    <li><strong>Define:</strong> State your users'' needs and problems as a clear problem statement.</li>
    <li><strong>Ideate:</strong> Challenge assumptions and create ideas for innovative solutions.</li>
    <li><strong>Prototype:</strong> Start creating representations of your solutions.</li>
    <li><strong>Test:</strong> Try your solutions out with real users to get feedback.</li>
</ol>', '<h2>Понимание дизайн-мышления</h2>
<p>Дизайн-мышление — это ориентированный на человека подход к инновациям, который объединяет потребности людей, возможности технологий и требования к успеху бизнеса.</p>
<h3>Пять этапов дизайн-мышления</h3>
<p>Этот процесс является итеративным и нелинейным, и состоит из пяти основных этапов:</p>
<ol>
    <li><strong>Эмпатия (Empathize):</strong> Исследуйте потребности ваших пользователей, чтобы получить глубокое понимание их поведения и проблем.</li>
    <li><strong>Определение (Define):</strong> Сформулируйте потребности и проблемы ваших пользователей в виде четкой постановки задачи.</li>
    <li><strong>Генерация идей (Ideate):</strong> Ставьте под сомнение предположения и создавайте идеи для инновационных решений.</li>
    <li><strong>Прототипирование (Prototype):</strong> Начните создавать представления ваших решений.</li>
    <li><strong>Тестирование (Test):</strong> Протестируйте свои решения на реальных пользователях, чтобы получить обратную связь.</li>
</ol>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (81, 21, 'Which stage of design thinking focuses on understanding the users'' frustrations and goals?', 'Какой этап дизайн-мышления сфокусирован на понимании болей и целей пользователей?', '["Define","Empathize","Ideate","Prototype"]', '["Определение (Define)","Эмпатия (Empathize)","Генерация идей (Ideate)","Прототипирование (Prototype)"]', 1, 'Empathize is all about user research, interviews, and observations to build empathy for who you are designing for.', 'Эмпатия полностью посвящена исследованию пользователей, интервью и наблюдениям для формирования понимания тех, для кого вы проектируете.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (82, 21, 'Is Design Thinking a linear process?', 'Является ли дизайн-мышление линейным процессом?', '["Yes, you must finish each step before moving to the next.","No, it is iterative and you frequently loop back to earlier steps based on new insights.","Only in small companies.","No, it is done entirely in a single workshop."]', '["Да, вы должны завершить каждый шаг перед переходом к следующему.","Нет, он итеративен, и вы часто возвращаетесь к более ранним шагам на основе новых инсайтов.","Только в небольших компаниях.","Нет, оно полностью проводится в рамках одного воркшопа."]', 1, 'Design thinking is fluid. Test results often lead you back to redefining the problem or generating new ideas.', 'Дизайн-мышление гибко. Результаты тестирования часто возвращают вас к переопределению проблемы или генерации новых идей.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (83, 21, 'What is the primary goal of the ''Define'' stage?', 'Какова основная цель этапа определения (Define)?', '["To sketch user interfaces","To create a clear problem statement based on user needs","To write frontend code","To interview target customers"]', '["Набросать пользовательские интерфейсы","Создать четкую формулировку проблемы на основе потребностей пользователей","Написать фронтенд-код","Провести интервью с целевыми клиентами"]', 1, 'The Define stage aggregates research insights into a concise user-centric problem statement.', 'Этап определения объединяет результаты исследований в лаконичную, ориентированную на пользователя формулировку проблемы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (84, 21, 'Who is at the center of the Design Thinking methodology?', 'Кто находится в центре методологии дизайн-мышления?', '["The developers","The corporate executives","The users","The designers"]', '["Разработчики","Руководители корпораций","Пользователи","Дизайнеры"]', 2, 'It is a human-centered design approach, placing the end-users'' goals and experiences at the heart of the design loop.', 'Это ориентированный на человека подход к проектированию, ставящий цели и опыт конечных пользователей во главу угла цикла проектирования.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 21, datetime('now', '-7 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 21, 100, 1, datetime('now', '-7 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (22, 6, 'Empathizing with Users', 'Эмпатия к пользователям', 1, '<h2>Building User Empathy</h2>
<p>Empathy is the foundational element of user-centered design. To create solutions that work, you must set aside your own assumptions and see the world through the users'' eyes.</p>
<h3>Empathy Maps</h3>
<p>An empathy map is a collaborative tool used to articulate what a user says, thinks, does, and feels. It helps teams align on user perspectives and spot hidden gaps in research.</p>
<h3>User Personas</h3>
<p>Personas are semi-fictional representations of your ideal users based on real data and research. They include demographics, motivations, frustrations, and goals, keeping the team focused on real human needs throughout development.</p>', '<h2>Формирование эмпатии к пользователям</h2>
<p>Эмпатия — это основополагающий элемент человеко-ориентированного проектирования. Чтобы создавать рабочие решения, вы должны отбросить собственные предположения и взглянуть на мир глазами пользователей.</p>
<h3>Карты эмпатии</h3>
<p>Карта эмпатии — это инструмент для совместной работы, используемый для формулирования того, что пользователь говорит, думает, делает и чувствует. Она помогает командам согласовать взгляды на пользователя и обнаружить скрытые пробелы в исследованиях.</p>
<h3>Персоны пользователей</h3>
<p>Персоны (User Personas) — это полувымышленные репрезентации ваших идеальных пользователей, основанные на реальных данных и исследованиях. Они включают демографические данные, мотивацию, разочарования и цели, удерживая внимание команды на реальных потребностях людей на протяжении всей разработки.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (85, 22, 'What are the four quadrants of a standard Empathy Map?', 'Каковы четыре квадранта стандартной карты эмпатии?', '["Says, Thinks, Does, Feels","Likes, Dislikes, Buys, Sells","Looks, Acts, Speaks, Writes","Wants, Needs, Fears, Hopes"]', '["Говорит, Думает, Делает, Чувствует","Нравится, Не нравится, Покупает, Продает","Выглядит, Действует, Говорит, Пишет","Хочет, Нуждается, Боится, Надеется"]', 0, 'Empathy maps capture what users Say, Think, Do, and Feel to organize qualitative research.', 'Карты эмпатии фиксируют то, что пользователи Говорят, Думают, Делают и Чувствуют, помогая упорядочить качественные исследования.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (86, 22, 'What is a user persona in UX Design?', 'Что такое персона пользователя (User Persona) в UX-дизайне?', '["A direct profile of one real client","A semi-fictional archetype representing a key user segment based on research","A list of target companies","A system user account role"]', '["Прямой профиль одного реального клиента","Полувымышленный архетип, представляющий ключевой сегмент пользователей на основе исследований","Список целевых компаний","Роль учетной записи пользователя системы"]', 1, 'Personas represent aggregate characteristics of user groups synthesized from field research.', 'Персоны представляют собой совокупность характеристик групп пользователей, обобщенных на основе полевых исследований.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (87, 22, 'Why should designers avoid design assumptions?', 'Почему дизайнерам следует избегать проектных предположений?', '["Because they make projects take longer.","Because designers are not the actual end-users.","Because assumptions are illegal in design systems.","Assumptions are fine; they speed up development."]', '["Потому что из-за них проекты длятся дольше.","Потому что дизайнеры не являются реальными конечными пользователями.","Потому что предположения недопустимы в дизайн-системах.","Предположения — это нормально, они ускоряют разработку."]', 1, 'Designing based on assumptions rather than real user behavior often results in products that are frustrating or useless to the target market.', 'Проектирование на основе предположений, а не реального поведения пользователей, часто приводит к созданию продуктов, которые вызывают раздражение или бесполезны для целевого рынка.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (88, 22, 'Which research method is best for building empathy directly?', 'Какой метод исследования лучше всего подходит для формирования эмпатии напрямую?', '["Analyzing website log metrics","Direct user interviews and observations","Distributing generic survey links","Reading competitor product descriptions"]', '["Анализ логов и метрик веб-сайта","Прямые интервью с пользователями и наблюдения","Рассылка общих ссылок на опросы","Чтение описаний продуктов конкурентов"]', 1, 'One-on-one sessions and contextual inquiries yield deeper emotional insights than cold statistics.', 'Индивидуальные сессии и контекстные исследования дают более глубокие эмоциональные инсайты, чем сухая статистика.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 22, datetime('now', '-6 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 22, 100, 1, datetime('now', '-6 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (23, 6, 'Defining Problem Statements', 'Формулирование проблемы', 1, '<h2>Crafting actionable problem statements</h2>
<p>The defining phase is where you synthesize user insights to form a meaningful, human-centered statement of the problem to solve.</p>
<h3>POV (Point of View) Statements</h3>
<p>A good problem statement should be framed using the POV formula:
<code>[User] needs [Need] because [Insight]</code>.</p>
<p>Example: "A busy working parent (User) needs to access healthy dinner recipes quickly (Need) because they want to spend more quality time with their kids instead of cooking all evening (Insight)."</p>
<h3>''How Might We'' (HMW) Questions</h3>
<p>Once you define the problem, reframe it into open-ended questions beginning with "How Might We". These act as launching pads for ideation brainstorms.</p>', '<h2>Создание практических формулировок проблем</h2>
<p>Этап определения — это момент, когда вы обобщаете пользовательские инсайты для формирования значимой, ориентированной на человека формулировки проблемы, которую предстоит решить.</p>
<h3>Формулировки POV (Point of View — Точка зрения)</h3>
<p>Хорошая формулировка проблемы должна быть оформлена с использованием формулы POV:
<code>[Пользователь] нуждается в [Потребность], потому что [Инсайт]</code>.</p>
<p>Пример: «Работающему родителю с высокой занятостью (Пользователь) необходимо быстро находить рецепты здоровых ужинов (Потребность), потому что он хочет проводить больше качественного времени со своими детьми вместо того, чтобы готовить весь вечер (Инсайт)».</p>
<h3>Вопросы «Как мы можем» (HMW — How Might We)</h3>
<p>После определения проблемы переформулируйте ее в открытые вопросы, начинающиеся со слов «Как мы можем...». Они послужат отправной точкой для брейнштормов на этапе генерации идей.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (89, 23, 'What is the primary formula for a Point of View (POV) statement?', 'Какова основная формула для формулировки Точки зрения (POV)?', '["User needs [Need] because [Insight]","System allows [Action] with [Result]","Company sells [Product] to [Segment]","Designer creates [Mockup] using [Tool]"]', '["Пользователь нуждается в [Потребность], потому что [Инсайт]","Система позволяет [Действие] с [Результат]","Компания продает [Продукт] для [Сегмент]","Дизайнер создает [Макет] с помощью [Инструмент]"]', 0, 'POV statements connect a user group, their specific need, and a deep emotional insight.', 'Формулировки POV связывают группу пользователей, их конкретную потребность и глубокий эмоциональный инсайт.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (90, 23, 'What does ''HMW'' stand for in Design Thinking?', 'Что означает аббревиатура ''HMW'' в дизайн-мышлении?', '["How Many Ways","How Might We","How Much Work","Help Me Write"]', '["How Many Ways (Как много способов)","How Might We (Как мы можем)","How Much Work (Как много работы)","Help Me Write (Помогите мне написать)"]', 1, 'How Might We is a creative query technique used to brainstorm solutions to defined problems.', '«Как мы можем» (How Might We) — это креативная техника формулирования вопросов, используемая для генерации идей по решению определенных проблем.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (91, 23, 'A good problem statement should be focused on:', 'Хорошая формулировка проблемы должна быть сосредоточена на:', '["The business profit targets","The technical stack details","The human users and their needs","The specific UI layout shapes"]', '["Целевых показателях прибыли бизнеса","Деталях технического стека","Пользователях-людях и их потребностях","Конкретных формах макета интерфейса"]', 2, 'Problem statements must remain user-centric, framing the issue through human experience rather than business metrics.', 'Формулировки проблем должны оставаться ориентированными на пользователя, представляя проблему через человеческий опыт, а не через бизнес-метрики.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (92, 23, 'Why should problem statements avoid mentioning specific solutions?', 'Почему в формулировках проблем следует избегать упоминания конкретных решений?', '["To prevent narrowing the scope of brainstorming too early","To avoid developer confusion","Because solutions are defined in the code","To make the statement look shorter"]', '["Чтобы предотвратить преждевременное сужение рамок мозгового штурма","Чтобы избежать путаницы среди разработчиков","Потому что решения определяются в коде","Чтобы формулировка выглядела короче"]', 0, 'Focusing on solutions prematurely restricts ideation. Keep the statement focused on the core challenge.', 'Преждевременное сосредоточение на решениях ограничивает генерацию идей. Держите формулировку сфокусированной на основной проблеме.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 23, datetime('now', '-5 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 23, 100, 1, datetime('now', '-5 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (24, 6, 'Ideation & Crazy Eights', 'Генерация идей и Crazy Eights', 1, '<h2>Generating Ideas</h2>
<p>Ideation is the stage where you generate as many ideas as possible. The rule of thumb here is: <strong>quantity over quality</strong>. Refinement happens later.</p>
<h3>Crazy Eights</h3>
<p>Crazy Eights is a fast-paced sketching exercise designed to challenge assumptions and push past the first, most obvious ideas.</p>
<p>Each designer folds a piece of paper into eight panels. A timer is set for 8 minutes, and everyone must sketch one distinct layout/solution idea per panel (1 minute per sketch). This constraints forces quick thinking and unlocks creative patterns.</p>', '<h2>Генерация идей</h2>
<p>Генерация идей (Ideation) — это этап, на котором вы создаете как можно больше идей. Золотое правило здесь: <strong>количество важнее качества</strong>. Доработка происходит позже.</p>
<h3>Метод Crazy Eights («Сумасшедшие восьмерки»)</h3>
<p>Crazy Eights — это быстрое упражнение по рисованию скетчей, разработанное для борьбы с предвзятыми мнениями и выхода за рамки первых, самых очевидных идей.</p>
<p>Каждый дизайнер складывает лист бумаги так, чтобы получилось восемь секций. Таймер устанавливается на 8 минут, и каждый должен нарисовать один отдельный макет/решение в каждой секции (1 минута на скетч). Это ограничение заставляет думать быстро и активизирует творческий процесс.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (93, 24, 'What is the core rule of the initial ideation phase?', 'Каково основное правило начальной фазы генерации идей?', '["Focus strictly on feasible ideas","Write detailed code logic","Prioritize quantity of ideas over quality","Keep layouts pixel-perfect"]', '["Сосредоточиться исключительно на реализуемых идеях","Писать детальную логику кода","Отдавать приоритет количеству идей, а не качеству","Соблюдать попиксельную точность (pixel-perfect) в макетах"]', 2, 'Ideation is about casting a wide net. Sifting and critique are deferred to later reviews.', 'Генерация идей призвана охватить как можно более широкий спектр вариантов. Отбор и критика откладываются на последующие обзоры.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (94, 24, 'What is the time constraint for the Crazy Eights exercise?', 'Каково временное ограничение для упражнения Crazy Eights?', '["8 hours","8 minutes (1 minute per sketch)","8 days","8 seconds"]', '["8 часов","8 минут (1 минута на скетч)","8 дней","8 секунд"]', 1, 'Crazy Eights is a rapid-fire technique requiring 8 sketches in 8 minutes.', 'Crazy Eights — это скоростная техника, требующая создания 8 скетчей за 8 минут.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (95, 24, 'How is a Crazy Eights sheet physically prepared?', 'Как физически подготавливается лист для Crazy Eights?', '["Cut into 8 individual cards","Folded into 8 panels","Colored with 8 pencils","Stapled to 8 boards"]', '["Разрезается на 8 отдельных карточек","Складывается на 8 секций","Раскрашивается 8 карандашами","Прикрепляется степлером к 8 доскам"]', 1, 'Folding a single sheet of paper into eight sections organizes the workspace for the fast sketches.', 'Складывание одного листа бумаги на восемь секций организует рабочее пространство для быстрого рисования набросков.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (96, 24, 'What is a major benefit of the Crazy Eights exercise?', 'В чем основное преимущество упражнения Crazy Eights?', '["It produces final high-fidelity assets.","It forces designers to move past their first, obvious ideas.","It generates clean CSS stylesheets.","It serves as a developer contract."]', '["Оно позволяет создавать готовые высокоточные макеты.","Оно заставляет дизайнеров выйти за рамки их первых, очевидных идей.","Оно генерирует чистые стили CSS.","Оно служит соглашением с разработчиками."]', 1, 'The fast pace blocks self-censorship, forcing designers to think of novel variations of their ideas.', 'Быстрый темп блокирует внутреннюю самоцензуру, заставляя дизайнеров придумывать новые вариации своих идей.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 24, datetime('now', '-4 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 24, 100, 1, datetime('now', '-4 days'));

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (7, 2, 'Module 2: User Research', 'Модуль 2: Исследование пользователей', 2);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (25, 7, 'Qualitative vs Quantitative Methods', 'Качественные методы против количественных', 1, '<h2>Understanding UX Research</h2>
<p>User research helps designers make data-driven decisions instead of relying on opinions. Research methods are split into Qualitative and Quantitative.</p>
<h3>Qualitative Research (The ''Why'')</h3>
<p>Deals with observing user behaviors, thoughts, and frustrations. It relies on direct feedback and observations. Examples: User interviews, focus groups, and usability studies. It explains <strong>why</strong> users behave the way they do.</p>
<h3>Quantitative Research (The ''What'')</h3>
<p>Deals with numbers, metrics, and structured datasets. Examples: Analytics data, heatmaps, A/B tests, and surveys with rating scales. It answers <strong>what</strong> users are doing, at what volume, and where they drop off.</p>', '<h2>Понимание UX-исследований</h2>
<p>Исследование пользователей (User Research) помогает дизайнерам принимать решения на основе данных, а не полагаться на личные мнения. Методы исследований делятся на качественные и количественные.</p>
<h3>Качественные исследования (Вопрос «Почему» / «Как» )</h3>
<p>Имеют дело с наблюдением за поведением пользователей, их мыслями и разочарованиями. Они опираются на прямую обратную связь и наблюдения. Примеры: интервью с пользователями, фокус-группы и юзабилити-тестирования. Они объясняют, <strong>почему</strong> пользователи ведут себя именно так.</p>
<h3>Количественные исследования (Вопрос «Что»)</h3>
<p>Имеют дело с числами, метриками и структурированными наборами данных. Примеры: аналитические данные, тепловые карты (heatmaps), A/B-тесты и опросы со шкалами оценки. Они дают ответ на то, <strong>что</strong> делают пользователи, в каком объеме и на каком этапе они уходят.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (97, 25, 'Which research type answers the ''why'' behind user behavior?', 'Какой тип исследований отвечает на вопрос «почему» стоит за поведением пользователей?', '["Quantitative","Qualitative","A/B Testing","Analytics"]', '["Количественные (Quantitative)","Качественные (Qualitative)","A/B-тестирование (A/B Testing)","Аналитика (Analytics)"]', 1, 'Qualitative research studies subjective experiences, motivations, and pain points.', 'Качественные исследования изучают субъективный опыт, мотивацию и болевые точки пользователей.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (98, 25, 'Which of the following is a quantitative research method?', 'Что из перечисленного является количественным методом исследования?', '["One-on-one user interview","Analyzing click heatmaps and page metrics","Affinity mapping session","Cognitive walkthrough"]', '["Индивидуальное интервью с пользователем","Анализ тепловых карт кликов и метрик страниц","Сессия построения карты сродства (affinity mapping)","Когнитивный анализ сценариев (cognitive walkthrough)"]', 1, 'Click heatmaps and page metrics provide numerical statistics, which is quantitative.', 'Тепловые карты кликов и метрики страниц предоставляют числовую статистику, что относится к количественным методам.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (99, 25, 'Why should a UX designer use BOTH research types?', 'Почему UX-дизайнеру следует использовать ОБА типа исследований?', '["To look more professional","Quantitative shows what is happening; qualitative explains why it is happening.","It is required by WCAG guidelines.","One is done by designers, the other by programmers."]', '["Чтобы выглядеть более профессионально","Количественные показывают, что происходит; качественные объясняют, почему это происходит.","Это требуется руководствами WCAG.","Одни проводятся дизайнерами, другие — программистами."]', 1, 'Combining stats with human stories gives a complete view of the product''s UX health.', 'Сочетание статистики с историями людей дает полное представление об успешности юзабилити продукта.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (100, 25, 'What does A/B testing compare?', 'Что сравнивает A/B-тестирование?', '["Two designs to see which performs better based on metrics","A designer''s work vs a programmer''s code","The cost of building two different features","Two target user personas"]', '["Два варианта дизайна, чтобы увидеть, какой из них работает лучше на основе метрик","Работу дизайнера и код программиста","Стоимость создания двух разных функций","Две целевые персоны пользователей"]', 0, 'A/B testing serves version A to half the users and version B to the other half, measuring conversions.', 'A/B-тестирование показывает версию A одной половине пользователей, а версию B — другой половине, измеряя конверсии.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 25, datetime('now', '-1 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 25, 75, 1, datetime('now', '-1 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (26, 7, 'Designing Effective Surveys & Interviews', 'Проектирование эффективных опросов и проведение интервью', 1, '<h2>Designing Surveys & Conducting Interviews</h2>
<p>Gathering high-quality user feedback requires careful preparation to prevent introducing bias.</p>
<h3>Effective User Interviews</h3>
<ul>
    <li><strong>Ask open-ended questions:</strong> Avoid questions that can be answered with a simple ''yes'' or ''no''. Use "Tell me about..." or "How do you..."</li>
    <li><strong>Avoid leading questions:</strong> Instead of "Why do you love this feature?", ask "What is your experience using this feature?"</li>
    <li><strong>Embrace silence:</strong> Give the interviewee space to speak and elaborate.</li>
</ul>
<h3>Survey Design</h3>
<p>Keep surveys short, target specific user groups, and mix multiple-choice rating scales (quantitative) with a few text input fields (qualitative).</p>', '<h2>Проектирование опросов и проведение интервью</h2>
<p>Сбор высококачественной обратной связи от пользователей требует тщательной подготовки во избежание внесения искажений и предвзятости.</p>
<h3>Эффективные интервью с пользователями</h3>
<ul>
    <li><strong>Задавайте открытые вопросы:</strong> Избегайте вопросов, на которые можно ответить простым «да» или «нет». Используйте формулировки вроде «Расскажите мне о...» или «Как вы обычно...»</li>
    <li><strong>Избегайте наводящих вопросов:</strong> Вместо «Почему вам нравится эта функция?» спросите «Каков ваш опыт использования этой функции?»</li>
    <li><strong>Используйте паузы:</strong> Дайте собеседнику возможность высказаться и подробнее изложить свои мысли.</li>
</ul>
<h3>Проектирование опросов</h3>
<p>Делайте опросы короткими, ориентируйте их на конкретные группы пользователей и сочетайте оценочные шкалы с вариантами ответов (количественные данные) с небольшим количеством текстовых полей ввода (качественные данные).</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (101, 26, 'Which of the following is an open-ended question?', 'Что из следующего является открытым вопросом?', '["Do you like our app?","Is the menu easy to find?","Tell me about a time you struggled to complete a purchase online.","Would you recommend this to a friend?"]', '["Вам нравится наше приложение?","Легко ли найти меню?","Расскажите о случае, когда вы не смогли завершить покупку в интернете.","Порекомендовали бы вы этот продукт другу?"]', 2, 'Asking a user to describe a specific memory prompts detailed storytelling rather than a binary yes/no reply.', 'Предложение пользователю описать конкретное воспоминание стимулирует развернутый рассказ, а не бинарный ответ «да» / «нет».');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (102, 26, 'What is a leading question in research?', 'Что такое наводящий вопрос в исследованиях?', '["A question that guides the interviewee toward a specific answer","The first question in a survey","A question asked by the lead designer","An open-ended prompt"]', '["Вопрос, который подталкивает респондента к определенному ответу","Первый вопрос в опросе","Вопрос, заданный ведущим дизайнером","Вопрос с открытым ответом"]', 0, 'Leading questions contaminate research by suggesting a preferred or expected answer.', 'Наводящие вопросы искажают результаты исследований, заранее предлагая предпочтительный или ожидаемый ответ.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (103, 26, 'Why is it important to test survey questions before sending them out?', 'Почему важно протестировать вопросы опроса перед их отправкой?', '["To ensure the layout looks attractive","To check for confusing language or biased questions","To start gathering response data","Surveys don''t need testing."]', '["Чтобы убедиться, что макет выглядит привлекательно","Чтобы выявить запутанные формулировки или предвзятые вопросы","Чтобы начать сбор данных о ответах","Опросы не нуждаются в тестировании."]', 1, 'Pre-testing prevents publishing confusing or double-barreled questions that could spoil your data.', 'Предварительное тестирование предотвращает публикацию запутанных или двойных вопросов, которые могут испортить ваши данные.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (104, 26, 'What is a best practice when an interviewee falls silent?', 'Что является лучшей практикой, когда респондент замолкает?', '["Immediately ask the next question","Answer the question for them","Wait patiently and allow them to gather their thoughts","End the interview session"]', '["Немедленно задать следующий вопрос","Ответить на вопрос за него","Терпеливо подождать и дать ему возможность собраться с мыслями","Завершить сессию интервью"]', 2, 'Silences often precede the most insightful reflections; interrupting them can cost valuable feedback.', 'Молчание часто предшествует наиболее глубоким размышлениям; прерывание паузы может лишить вас ценной обратной связи.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 26, datetime('now', '-1 days'));
INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, 26, 75, 1, datetime('now', '-1 days'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (27, 7, 'Conducting Usability Testing', 'Проведение юзабилити-тестирования', 1, '<h2>Testing Layout Usability</h2>
<p>Usability testing is the process of evaluating a product by testing it with representative users.</p>
<h3>Key Principles</h3>
<ul>
    <li><strong>Test tasks, not features:</strong> Give users a realistic goal (e.g. "Find a laptop under $800 and add it to your cart") rather than telling them what buttons to click.</li>
    <li><strong>Think-aloud protocol:</strong> Ask users to speak their thoughts, actions, and feelings out loud as they complete the tasks.</li>
    <li><strong>Observe friction:</strong> Watch where users hesitate, click the wrong link, or express frustration. What they do is often more telling than what they say.</li>
</ul>', '<h2>Тестирование юзабилити макетов</h2>
<p>Юзабилити-тестирование (удобство использования) — это процесс оценки продукта путем его тестирования на репрезентативных пользователях.</p>
<h3>Ключевые принципы</h3>
<ul>
    <li><strong>Тестируйте задачи, а не функции:</strong> Дайте пользователям реалистичную цель (например, «Найдите ноутбук стоимостью менее $800 и добавьте его в корзину»), вместо того чтобы указывать им, какие кнопки нажимать.</li>
    <li><strong>Протокол размышления вслух (Think-aloud):</strong> Просите пользователей проговаривать свои мысли, действия и чувства вслух по мере выполнения задач.</li>
    <li><strong>Наблюдайте за трением (friction):</strong> Следите за тем, где пользователи колеблются, кликают не по тем ссылкам или выражают недовольство. То, что они делают, часто говорит о большем, чем то, что они говорят.</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (105, 27, 'What is the ''think-aloud'' protocol in usability testing?', 'Что такое протокол размышления вслух (think-aloud) в юзабилити-тестировании?', '["The designer explaining how the app works out loud","The user vocalizing their thought process as they perform tasks","The team reading test scripts together","A method for checking browser accessibility"]', '["Объяснение дизайнером работы приложения вслух","Озвучивание пользователем хода своих мыслей во время выполнения задач","Совместное чтение сценариев тестирования командой","Метод проверки доступности интерфейса в браузере"]', 1, 'Vocalizing thoughts helps the tester understand the user''s mental model and frustrations.', 'Озвучивание мыслей помогает исследователю понять ментальную модель пользователя и его затруднения.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (106, 27, 'How should tasks be presented to usability test participants?', 'Как должны представляться задачи участникам юзабилити-тестирования?', '["Step-by-step instructions of what buttons to click","Goal-oriented scenarios (e.g. ''Purchase a flight to Boston'')","By showing them code examples","Letting them browse without any goal"]', '["Пошаговые инструкции о том, какие кнопки нажимать","Сценарии, ориентированные на цель (например, «Купите билет на самолет до Бостона»)","Путем демонстрации примеров кода","Предоставлением возможности просматривать сайт без определенной цели"]', 1, 'Scenario-based tasks mimic real-world usage, revealing whether the navigation is intuitive.', 'Задачи на основе сценариев имитируют реальное использование продукта, показывая, является ли навигация интуитивно понятной.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (107, 27, 'What is the role of the moderator in a usability test?', 'Какова роль модератора в юзабилити-тестировании?', '["To defend the design decisions","To guide, observe, and avoid helping the user overcome friction","To write frontend code","To grade the user''s performance"]', '["Защищать проектные решения","Направлять, наблюдать и избегать помощи пользователю в преодолении затруднений","Писать фронтенд-код","Оценивать продуктивность пользователя"]', 1, 'Helping the user bypass obstacles defeats the test; the moderator must observe raw difficulties.', 'Помощь пользователю в обходе препятствий делает тест бессмысленным; модератор должен наблюдать за реальными трудностями, с которыми сталкивается пользователь.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (108, 27, 'According to research, how many users are usually enough to find 85% of usability issues?', 'Согласно исследованиям, какого количества пользователей обычно достаточно для выявления 85% проблем юзабилити?', '["50-100","5","500","1"]', '["50-100","5","500","1"]', 1, 'Jakob Nielsen''s research shows that testing with just 5 users exposes the vast majority of usability flaws.', 'Исследования Якоба Нильсена показывают, что тестирование всего с 5 пользователями позволяет выявить подавляющее большинство недостатков юзабилити.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (28, 7, 'Affinity Mapping & Synthesis', 'Построение карт сродства (affinity mapping) и синтез данных', 1, '<h2>Synthesizing Research Findings</h2>
<p>After research, you are left with transcripts, survey results, and notes. The next step is synthesizing this data to uncover actionable insights.</p>
<h3>Affinity Mapping</h3>
<p>Affinity mapping is a collaborative process where the team writes down research observations on sticky notes and groups them based on natural relationships.
This categorizes feedback and helps identify major pain points and design opportunities.</p>
<h3>From Findings to Insights</h3>
<p>Grouping cards reveals trends. The team can translate these categories into core insights and feature recommendations.</p>', '<h2>Синтез результатов исследований</h2>
<p>После проведения исследований у вас остаются расшифровки интервью, результаты опросов и заметки. Следующим шагом является синтез этих данных для выявления практических инсайтов.</p>
<h3>Карты сродства (Affinity Mapping)</h3>
<p>Построение карты сродства — это совместный процесс, в ходе которого команда записывает результаты исследований на стикерах и группирует их на основе естественных взаимосвязей. Это позволяет категоризировать отзывы и помогает определить основные болевые точки и возможности для дизайна.</p>
<h3>От результатов к инсайтам</h3>
<p>Группировка карточек выявляет тенденции. Команда может транслировать эти категории в ключевые инсайты и рекомендации по функциям.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (109, 28, 'What is an Affinity Map used for?', 'Для чего используется Карта сродства (Affinity Map)?', '["Designing color palettes","Grouping and categorizing qualitative research notes to identify patterns","Calculating project budgets","Creating database relational links"]', '["Проектирования цветовых палитр","Группировки и категоризации заметок качественных исследований для выявления закономерностей","Расчета бюджетов проектов","Создания реляционных связей в базе данных"]', 1, 'Affinity mapping organizes raw research observations into clustered groups of shared topics.', 'Метод карт сродства организует разрозненные результаты исследований в кластерные группы по общим темам.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (110, 28, 'What physical or digital medium is most associated with affinity mapping?', 'Какое физическое или цифровое средство больше всего ассоциируется с affinity mapping?', '["Spreadsheet cells","Sticky notes","Markdown documents","Video clips"]', '["Ячейки электронных таблиц","Стикеры (sticky notes)","Документы Markdown","Видеоклипы"]', 1, 'Sticky notes (digital or physical) are easily rearranged, making them perfect for clustering.', 'Стикеры (цифровые или физические) легко перемещать, что делает их идеальными для кластеризации данных.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (111, 28, 'Why is synthesis important in the design loop?', 'Почему синтез важен в цикле проектирования?', '["It generates raw data.","It translates raw observations into patterns and actionable design directions.","It formats code stylesheets.","It serves as user-facing documentation."]', '["Он генерирует исходные данные.","Он превращает разрозненные наблюдения в закономерности и практические направления дизайна.","Он форматирует таблицы стилей кода.","Он служит документацией для пользователей."]', 1, 'Without synthesis, you have raw data but no cohesive story about what needs changing.', 'Без синтеза у вас есть исходные данные, но нет связной истории о том, что именно требует изменений.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (112, 28, 'Who should participate in synthesis sessions?', 'Кто должен участвовать в сессиях синтеза?', '["Only the user research lead","The cross-functional product team (designers, developers, PMs)","Only the database architect","The end-users themselves"]', '["Только руководитель направления исследований пользователей","Кросс-функциональная продуктовая команда (дизайнеры, разработчики, менеджеры по продукту)","Только архитектор базы данных","Сами конечные пользователи"]', 1, 'Involving developers and PMs early helps build a shared understanding of user issues.', 'Раннее вовлечение разработчиков и продукт-менеджеров помогает сформировать общее понимание проблем пользователей.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (8, 2, 'Module 3: Wireframing', 'Модуль 3: Создание каркасов (вайрфрейминг)', 3);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (29, 8, 'Low-Fidelity Sketching', 'Низкодетализированные наброски (Low-Fidelity Sketching)', 1, '<h2>Drafting Low-Fidelity Layouts</h2>
<p>Wireframing is the skeleton of a design. It focuses on structure, layout, and content placement without the distraction of colors, fonts, or images.</p>
<h3>Why Low-Fidelity?</h3>
<p>Low-fidelity sketching (often on paper or whiteboards) is cheap, fast, and easy to change. Because they look temporary, stakeholders are more willing to give honest feedback on structural concepts, rather than minor details.</p>
<h3>Best Practices</h3>
<ul>
    <li>Use placeholders like boxes with an ''X'' to represent images.</li>
    <li>Use placeholder lines or ''Lorem Ipsum'' text for copy.</li>
    <li>Focus on layout flow and visual hierarchy.</li>
</ul>', '<h2>Разработка низкодетализированных макетов</h2>
<p>Вайрфрейминг (создание каркасов) — это скелет дизайна. Он фокусируется на структуре, компоновке и размещении контента, не отвлекаясь на цвета, шрифты или изображения.</p>
<h3>Почему именно низкая детализация (Low-Fidelity)?</h3>
<p>Низкодетализированные наброски (часто на бумаге или маркерных досках) — это дешевый, быстрый и простой способ внесения изменений. Поскольку они выглядят временными, заинтересованные стороны охотнее дают честную обратную связь по структурным концепциям, а не по мелким деталям.</p>
<h3>Лучшие практики</h3>
<ul>
    <li>Используйте плейсхолдеры, такие как прямоугольники с буквой «X», для обозначения изображений.</li>
    <li>Используйте линии-заполнители или текст «Lorem Ipsum» для копирайтинга.</li>
    <li>Фокусируйтесь на логике макета и визуальной иерархии.</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (113, 29, 'What is the primary focus of wireframing?', 'Что является основным фокусом вайрфрейминга?', '["Choosing brand colors","Defining page layout, structure, and content hierarchy","Writing frontend code","Detailing animation transitions"]', '["Выбор фирменных цветов","Определение макета страницы, структуры и иерархии контента","Написание фронтенд-кода","Детализация анимационных переходов"]', 1, 'Wireframes map out content blocks and navigation flows before applying visual treatments.', 'Вайрфреймы намечают блоки контента и навигационные потоки до применения визуального оформления.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (114, 29, 'Why is sketching on paper useful early in design?', 'Почему наброски на бумаге полезны на ранних стадиях проектирования?', '["It produces final art assets.","It is cheap, rapid, and encourages structural feedback instead of detail critique.","It is easier to program from.","It ensures WCAG compliance automatically."]', '["Они позволяют создавать готовые графические ресурсы.","Это дешево, быстро и стимулирует отзывы по структуре, а не критику деталей.","С них проще программировать.","Они автоматически гарантируют соответствие стандартам WCAG."]', 1, 'Paper sketches prevent getting bogged down in pixels, keeping focus on layout ideas.', 'Бумажные наброски предотвращают застревание в пикселях, удерживая внимание на идеях компоновки.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (115, 29, 'How are images represented in a standard low-fidelity wireframe?', 'Как изображаются картинки в стандартном низкодетализированном каркасе?', '["Detailed high-resolution stock photos","Colored shapes","Boxes containing an ''X''","Blank space only"]', '["Детальные стоковые фотографии высокого разрешения","Цветные фигуры","Прямоугольники с буквой «X» внутри","Только пустое пространство"]', 2, 'A box with a diagonal ''X'' is the universal design pattern for an image placeholder.', 'Прямоугольник с диагональной буквой «X» — это универсальный паттерн проектирования для плейсхолдера изображения.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (116, 29, 'Should you use final typography in low-fidelity wireframes?', 'Следует ли использовать финальную типографику в низкодетализированных каркасах?', '["Yes, to show the brand styling.","No, use simple generic block text to avoid stylistic distractions.","Only in dark mode designs.","Only for the main page header."]', '["Да, чтобы продемонстрировать фирменный стиль.","Нет, используйте простой шаблонный текст, чтобы избежать стилистических отвлечений.","Только в дизайнах с темной темой.","Только для главного заголовка страницы."]', 1, 'Generic text or lines keeps stakeholder reviews centered on structural architecture.', 'Шаблонный текст или линии позволяют удерживать обсуждения с заинтересованными сторонами вокруг структуры архитектуры.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (30, 8, 'Information Architecture & Sitemaps', 'Информационная архитектура и карты сайтов', 1, '<h2>Organizing Content: Information Architecture</h2>
<p>Information Architecture (IA) is the practice of deciding how to arrange the parts of something to make it understandable.</p>
<h3>Sitemaps</h3>
<p>A sitemap is a visual diagram showing the hierarchical structure of a website or application. It outlines the relationship between pages (e.g. parent, child, sibling pages) and maps out the navigation paths users can take.</p>
<h3>Card Sorting</h3>
<p>Card sorting is a research technique used to design or evaluate the information architecture of a site. Users group labels into categories that make logical sense to them, helping you design intuitive menus.</p>', '<h2>Организация контента: информационная архитектура</h2>
<p>Информационная архитектура (IA) — это практика структурирования и организации контента, направленная на то, чтобы сделать его понятным для пользователей.</p>
<h3>Карты сайтов (Sitemaps)</h3>
<p>Карта сайта — это визуальная схема, показывающая иерархическую структуру веб-сайта или приложения. Она описывает связи между страницами (например, родительские, дочерние, соседние страницы) и намечает навигационные пути пользователей.</p>
<h3>Сортировка карточек (Card Sorting)</h3>
<p>Сортировка карточек — это метод исследования, используемый для проектирования или оценки информационной архитектуры сайта. Пользователи группируют карточки с названиями разделов в категории, которые кажутся им логичными, что помогает проектировать интуитивно понятные меню.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (117, 30, 'What is Information Architecture (IA)?', 'Что такое информационная архитектура (IA)?', '["The hardware structure of servers","The structural organization and classification of content to support usability","The code architecture of React apps","The choice of design fonts and spacing"]', '["Аппаратная структура серверов","Структурная организация и классификация контента для обеспечения удобства использования (юзабилити)","Архитектура кода приложений React","Выбор шрифтов дизайна и расстояний"]', 1, 'IA focuses on structuring content logically so users can navigate and locate information easily.', 'IA фокусируется на логическом структурировании контента, чтобы пользователи могли легко ориентироваться и находить информацию.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (118, 30, 'What does a sitemap diagram visualize?', 'Что визуализирует схема карты сайта?', '["User interface color palettes","The folder structure of backend code","The hierarchical relationship and flow between app pages","The database table keys"]', '["Цветовые палитры пользовательского интерфейса","Структуру папок бэкенд-кода","Иерархические взаимосвязи и переходы между страницами приложения","Ключи таблиц базы данных"]', 2, 'Sitemaps illustrate the page structure, menu levels, and navigation paths of a platform.', 'Карты сайтов иллюстрируют структуру страниц, уровни меню и пути навигации на платформе.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (119, 30, 'What is the card sorting method used for?', 'Для чего используется метод сортировки карточек?', '["Testing website load speeds","Helping design intuitive content categorization based on user input","Arranging database schemas","Calculating subscription fees"]', '["Тестирования скорости загрузки веб-сайта","Помощи в проектировании интуитивно понятной категоризации контента на основе мнений пользователей","Организации схем баз данных","Расчета стоимости подписки"]', 1, 'Card sorting lets users organize labels, showing how they group concepts in their minds.', 'Сортировка карточек позволяет пользователям упорядочивать ярлыки, показывая, как они группируют понятия в своем сознании.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (120, 30, 'Which of the following is a primary benefit of good IA?', 'Что из перечисленного является основным преимуществом хорошей IA?', '["Faster API response rates","Users finding what they need with minimal cognitive effort","Fewer CSS code bugs","Higher graphic resolution"]', '["Более высокая скорость ответа API","Поиск пользователями нужной информации с минимальными когнитивными усилиями","Меньшее количество багов в коде CSS","Более высокое графическое разрешение"]', 1, 'When information is structured logically, users don''t have to search or guess where menus lead.', 'Когда информация структурирована логически, пользователям не приходится блуждать по сайту или угадывать, куда ведут меню.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (31, 8, 'Visual Hierarchy & Gestalt Principles', 'Визуальная иерархия и гештальт-принципы', 1, '<h2>Directing User Attention</h2>
<p>Visual hierarchy refers to the arrangement or presentation of elements in a way that implies importance. Good hierarchy guides the user''s eye to the most critical actions first.</p>
<h3>Gestalt Principles</h3>
<p>Originating from psychology, these principles describe how humans naturally group visual elements to make sense of the world:</p>
<ul>
    <li><strong>Proximity:</strong> Elements close to each other are perceived as a group.</li>
    <li><strong>Similarity:</strong> Elements sharing visual traits (color, shape) are grouped together.</li>
    <li><strong>Common Region:</strong> Elements enclosed within a border or background are seen as related.</li>
    <li><strong>Continuity:</strong> The eye is drawn to follow paths and lines.</li>
</ul>', '<h2>Управление вниманием пользователя</h2>
<p>Визуальная иерархия — это такое расположение или представление элементов, которое указывает на их важность. Хорошая иерархия направляет взгляд пользователя к наиболее важным действиям в первую очередь.</p>
<h3>Гештальт-принципы</h3>
<p>Происходящие из психологии, эти принципы описывают, как люди естественным образом группируют визуальные элементы для восприятия окружающего мира:</p>
<ul>
    <li><strong>Близость (Proximity):</strong> Элементы, расположенные близко друг к другу, воспринимаются как группа.</li>
    <li><strong>Сходство (Similarity):</strong> Элементы, имеющие общие визуальные черты (цвет, форму), группируются вместе.</li>
    <li><strong>Общая область (Common Region):</strong> Элементы, заключенные в рамку или находящиеся на общем фоне, воспринимаются как связанные.</li>
    <li><strong>Непрерывность (Continuity):</strong> Глаз стремится следовать по путям и линиям.</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (121, 31, 'Which Gestalt principle states that objects close to each other are perceived as sharing a relation?', 'Какой гештальт-принцип утверждает, что объекты, расположенные близко друг к другу, воспринимаются как имеющие связь?', '["Similarity","Proximity","Closure","Common Fate"]', '["Сходство (Similarity)","Близость (Proximity)","Замкнутость (Closure)","Общая судьба (Common Fate)"]', 1, 'Proximity means spatial closeness signals functional relationship to the brain.', 'Близость означает, что пространственная близость сигнализирует мозгу о функциональной связи элементов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (122, 31, 'How can a designer create visual hierarchy on a page?', 'Как дизайнер может создать визуальную иерархию на странице?', '["Making all elements the exact same size","Varying scale, weight, color, and spacing to emphasize key elements","Using as many different fonts as possible","Placing all content in the center"]', '["Делая все элементы абсолютно одинакового размера","Варьируя масштаб, насыщенность, цвет и отступы для выделения ключевых элементов","Используя как можно больше различных шрифтов","Размещая весь контент по центру"]', 1, 'Contrasting size, weight, and color lets you establish a clear reading order for the eye.', 'Контраст размера, насыщенности и цвета позволяет установить четкий порядок чтения для глаз.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (123, 31, 'Which principle is utilized when placing card items within borders?', 'Какой принцип используется при помещении элементов карточек в рамки?', '["Proximity","Similarity","Common Region","Symmetry"]', '["Близость (Proximity)","Сходство (Similarity)","Общая область (Common Region)","Симметрия (Symmetry)"]', 2, 'Enclosing elements within a card container sets a clear boundary, grouping them visually.', 'Заключение элементов внутрь контейнера карточки устанавливает четкую границу, группируя их визуально.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (124, 31, 'What is the primary action on a landing page called in UX?', 'Как называется основное действие на целевой странице в UX?', '["The Header Option","The Call to Action (CTA)","The Anchor Link","The Secondary Action"]', '["Опция заголовка (Header Option)","Призыв к действию (CTA — Call to Action)","Якорная ссылка (Anchor Link)","Второстепенное действие (Secondary Action)"]', 1, 'The CTA is the main action you want users to take (e.g. ''Sign Up'', ''Buy Now'').', 'CTA — это главное действие, которое вы хотите получить от пользователя (например, «Зарегистрироваться», «Купить сейчас»).');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (32, 8, 'Consistency & Design Patterns', 'Согласованность и паттерны проектирования', 1, '<h2>Designing with Consistency</h2>
<p>Consistency reduces cognitive load. If similar actions behave differently in different parts of your application, users will feel confused and frustrated.</p>
<h3>Design Systems</h3>
<p>A design system is a collection of reusable components, guided by clear standards, that can be assembled to build any number of applications.</p>
<h3>Design Patterns</h3>
<p>Design patterns are standardized solutions to common problems. Examples include search bars in headers, profile icons in top-right corners, and shopping carts. Breaking these patterns requires strong reasons, as users rely on them to navigate familiar interfaces.</p>', '<h2>Проектирование с соблюдением согласованности</h2>
<p>Согласованность (consistency) снижает когнитивную нагрузку. Если схожие действия ведут себя по-разному в разных частях вашего приложения, пользователи будут чувствовать себя растерянными и разочарованными.</p>
<h3>Дизайн-системы</h3>
<p>Дизайн-система — это коллекция переиспользуемых компонентов, руководствующаяся четкими стандартами, которая может быть собрана для создания любого количества приложений.</p>
<h3>Паттерны проектирования (дизайн-паттерны)</h3>
<p>Паттерны проектирования — это стандартизированные решения распространенных проблем. Примерами являются строки поиска в заголовках сайтов, иконки профилей в правом верхнем углу и корзины покупок. Нарушение этих паттернов требует веских причин, так как пользователи полагаются на них для навигации в привычных интерфейсах.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (125, 32, 'Why are design patterns like placing the search bar in the header useful?', 'Почему полезны такие паттерны проектирования, как размещение строки поиска в заголовке?', '["They are legally mandated.","They leverage existing user habits from other websites, reducing learning time.","They require less code.","They are recommended by search engines."]', '["Они закреплены на законодательном уровне.","Они используют существующие привычки пользователей по работе с другими сайтами, сокращая время на обучение.","Они требуют меньше кода.","Они рекомендуются поисковыми системами."]', 1, 'Familiar layouts allow users to navigate immediately without having to figure out a new interface.', 'Знакомые компоновки позволяют пользователям мгновенно ориентироваться без необходимости разбираться в новом интерфейсе.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (126, 32, 'What is a major advantage of using a Design System?', 'В чем основное преимущество использования дизайн-системы?', '["It removes the need for web hosting.","It ensures visual consistency and speeds up development via reusable blocks.","It guarantees zero server bugs.","It replaces the need for javascript coding."]', '["Она избавляет от необходимости в веб-хостинге.","Она обеспечивает визуальную согласованность и ускоряет разработку за счет переиспользуемых блоков.","Она гарантирует отсутствие серверных багов.","Она заменяет необходимость программирования на JavaScript."]', 1, 'Design systems align design and engineering teams on standard components and tokens.', 'Дизайн-системы координируют команды дизайнеров и разработчиков вокруг общих компонентов и токенов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (127, 32, 'What is cognitive load?', 'Что такое когнитивная нагрузка?', '["The processing power of a backend database","The amount of mental effort required by a user to complete a task","The weight of asset images on page speed","The number of users active on a server"]', '["Вычислительная мощность бэкенд-базы данных","Объем умственных усилий, требуемый от пользователя для выполнения задачи","Влияние веса медиафайлов изображений на скорость страницы","Количество активных пользователей на сервере"]', 1, 'High cognitive load causes user fatigue and errors; clean layouts minimize this friction.', 'Высокая когнитивная нагрузка вызывает утомление пользователей и приводит к ошибкам; чистые макеты сводят это трение к минимуму.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (128, 32, 'Which type of consistency refers to styling similarities within the same app?', 'Какой тип согласованности относится к стилистическому сходству внутри одного приложения?', '["External consistency","Internal consistency","Relational consistency","Layout consistency"]', '["Внешняя согласованность (External consistency)","Внутренняя согласованность (Internal consistency)","Реляционная согласованность (Relational consistency)","Согласованность макета (Layout consistency)"]', 1, 'Internal consistency ensures buttons, input fields, and alerts look and behave identical across all pages of a single product.', 'Внутренняя согласованность гарантирует, что кнопки, поля ввода и предупреждения выглядят и ведут себя одинаково на всех страницах одного продукта.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (9, 2, 'Module 4: Prototyping', 'Модуль 4: Прототипирование', 4);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (33, 9, 'High-Fidelity & Interactive Prototypes', 'Высокодетализированные и интерактивные прототипы', 1, '<h2>Interactive Prototypes</h2>
<p>Interactive prototyping bridges the gap between static design specs and functional software. It simulates the real app experience for testing.</p>
<h3>High-Fidelity</h3>
<p>High-fidelity prototypes feature actual colors, real typography, branding, and imagery. They look and feel like a finished product, allowing for highly accurate user feedback during testing.</p>
<h3>Transitions & Micro-interactions</h3>
<p>Adding motion (like slide-out menus or hover state changes) helps users understand state transitions and provides satisfying feedback, making the app feel premium.</p>', '<h2>Интерактивные прототипы</h2>
<p>Интерактивное прототипирование устраняет разрыв между статичными спецификациями дизайна и функциональным программным обеспечением. Оно имитирует реальный пользовательский опыт работы с приложением для тестирования.</p>
<h3>Высокая детализация (High-Fidelity)</h3>
<p>Высокодетализированные прототипы содержат настоящие цвета, реальную типографику, брендинг и изображения. Они выглядят и ощущаются как готовый продукт, что позволяет получать очень точную обратную связь от пользователей во время тестирования.</p>
<h3>Переходы и микроанимации (Micro-interactions)</h3>
<p>Добавление анимации движения (например, выезжающих меню или изменения состояния при наведении) помогает пользователям понять переходы состояний интерфейса и обеспечивает приятный отклик, делая приложение более качественным.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (129, 33, 'What characterizes a high-fidelity prototype?', 'Что характеризует высокодетализированный (high-fidelity) прототип?', '["Black and white layouts with placeholder boxes","Interactive components featuring real branding, colors, and final copy","The production database schema","The raw javascript source code files"]', '["Черно-белые макеты с блоками-заполнителями","Интерактивные компоненты с реальным брендингом, цветами и финальными текстами","Схема рабочей базы данных","Исходные файлы JavaScript-кода"]', 1, 'High-fidelity mockups closely match the visual appearance of the final built product.', 'Высокодетализированные макеты в точности соответствуют внешнему виду готового разрабатываемого продукта.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (130, 33, 'What is a micro-interaction?', 'Что такое микроанимация (микроактивность / micro-interaction)?', '["A database transaction query","A small visual feedback event, like a button changing color on hover","A short team meeting","A user interview script"]', '["Транзакционный запрос к базе данных","Небольшое событие визуального отклика, например, изменение цвета кнопки при наведении","Короткая встреча команды","Сценарий интервью с пользователем"]', 1, 'Micro-interactions provide feedback on minor actions, acknowledging user inputs gracefully.', 'Микроанимации обеспечивают обратную связь для незначительных действий, плавно подтверждая ввод пользователя.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (131, 33, 'Why are interactive prototypes valuable for user testing?', 'Почему интерактивные прототипы ценны для тестирования пользователей?', '["They validate backend API speeds.","They allow users to interact with mock flows as if the app was fully functional, revealing logic issues.","They are cheaper to build than paper wireframes.","They replace the production environment."]', '["Они проверяют скорость работы бэкенд-API.","Они позволяют пользователям взаимодействовать с макетами сценариев так, будто приложение полностью функционально, выявляя логические проблемы.","Их создание обходится дешевле, чем создание бумажных каркасов.","Они заменяют рабочую среду эксплуатации."]', 1, 'Testing clickable mockups exposes navigation issues before developers write a line of code.', 'Тестирование кликабельных макетов выявляет проблемы с навигацией до того, как разработчики напишут хотя бы одну строчку кода.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (132, 33, 'Which tool is commonly used to create interactive UX prototypes?', 'Какой инструмент обычно используется для создания интерактивных UX-прототипов?', '["VS Code","Figma","Docker","MySQL WorkBench"]', '["VS Code","Figma","Docker","MySQL WorkBench"]', 1, 'Figma is a industry-standard application for UI design and interactive prototyping.', 'Figma — это отраслевой стандарт приложений для проектирования интерфейсов и создания интерактивных прототипов.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (34, 9, 'Usability Iteration & Feedback', 'Итерации юзабилити и обратная связь', 1, '<h2>Iterative Design Loops</h2>
<p>Designing is a cycle of drafting, testing, learning, and refining. Iteration is where real usability improvements happen.</p>
<h3>Analyzing Test Feedback</h3>
<p>After testing, group the issues users faced and prioritize them based on severity:</p>
<ul>
    <li><strong>Critical:</strong> Blocks task completion (e.g. broken checkout flow).</li>
    <li><strong>Major:</strong> Causes high frustration but has a workaround.</li>
    <li><strong>Minor:</strong> Aesthetic feedback or small inconveniences.</li>
</ul>
<p>Address critical blocks first before refining smaller details.</p>', '<h2>Итеративные циклы проектирования</h2>
<p>Проектирование — это непрерывный цикл создания эскизов, тестирования, извлечения уроков и доработки. Именно в итерации происходят реальные улучшения удобства использования.</p>
<h3>Анализ отзывов о тестировании</h3>
<p>После проведения тестирования сгруппируйте проблемы, с которыми столкнулись пользователи, и расставьте приоритеты в зависимости от степени их критичности:</p>
<ul>
    <li><strong>Критические (Critical):</strong> Блокируют выполнение задачи (например, сломанный процесс оформления заказа).</li>
    <li><strong>Серьезные (Major):</strong> Вызывают сильное раздражение, но имеют обходное решение.</li>
    <li><strong>Незначительные (Minor):</strong> Эстетические замечания или небольшие неудобства.</li>
</ul>
<p>Решайте критические проблемы блокировки в первую очередь, прежде чем дорабатывать более мелкие детали.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (133, 34, 'What is iterative design?', 'Что такое итеративный дизайн?', '["Designing once and handing off to developers","A repetitive cycle of designing, testing, and refining based on user feedback","Creating multiple identical layouts","Formatting code structures"]', '["Проектирование один раз и передача разработчикам","Повторяющийся цикл проектирования, тестирования и доработки на основе отзывов пользователей","Создание нескольких идентичных макетов","Форматирование структур кода"]', 1, 'Iterative design continually refines the product based on feedback loops.', 'Итеративный дизайн непрерывно совершенствует продукт на основе петель обратной связи.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (134, 34, 'How should usability feedback issues be prioritized?', 'Как следует приоритизировать проблемы юзабилити из отзывов?', '["By how easy they are to fix","By the severity of their impact on user task completion","By which team member reported them","Randomly"]', '["По тому, насколько легко их исправить","По степени влияния их серьезности на выполнение пользователем задач","По тому, какой именно член команды сообщил о них","Случайным образом"]', 1, 'Fixing critical blockers that stop users from completing goals takes precedence over cosmetics.', 'Устранение критических препятствий, мешающих пользователям достигать целей, имеет приоритет перед косметическими доработками.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (135, 34, 'What defines a ''critical'' usability issue?', 'Что определяет «критическую» проблему юзабилити?', '["A spelling error in a label","An issue that completely blocks a user from completing their target task","A button that is slightly off-center","A font style that is hard to read"]', '["Орфографическая ошибка в тексте","Проблема, которая полностью блокирует выполнение пользователем целевой задачи","Кнопка, которая слегка смещена относительно центра","Стиль шрифта, который трудно читать"]', 1, 'Critical issues are blocking defects (e.g., cannot find or submit the submit button).', 'Критические проблемы представляют собой блокирующие дефекты (например, невозможность найти или нажать кнопку отправки).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (136, 34, 'What is the best source of insights for your next design iteration?', 'Что является лучшим источником инсайтов для следующей итерации дизайна?', '["Competitor site designs only","Direct user behavior and feedback gathered during testing","The developer team''s preferences","The CEO''s suggestions"]', '["Исключительно дизайн сайтов конкурентов","Непосредственное поведение и отзывы пользователей, собранные во время тестирования","Предпочтения команды разработчиков","Предложения генерального директора"]', 1, 'Observing real struggles during usability testing provides the most reliable directions for updates.', 'Наблюдение за реальными трудностями в ходе юзабилити-тестирования дает наиболее надежные направления для обновлений.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (35, 9, 'Designing for Accessibility (WCAG)', 'Проектирование с учетом доступности (WCAG)', 1, '<h2>Accessibility in UX Design</h2>
<p>Accessibility (a11y) ensures that digital products are usable by everyone, including people with visual, motor, auditory, or cognitive disabilities.</p>
<h3>WCAG Guidelines</h3>
<p>The Web Content Accessibility Guidelines (WCAG) outline standards for digital accessibility, based on four principles (POUR):</p>
<ul>
    <li><strong>Perceivable:</strong> Users must be able to perceive information (e.g. text contrast, alt text).</li>
    <li><strong>Operable:</strong> Interfaces must be operable (e.g. keyboard navigation, sufficient time).</li>
    <li><strong>Understandable:</strong> Content and operations must be easy to understand.</li>
    <li><strong>Robust:</strong> Content must be compatible with assistive technologies (like screen readers).</li>
</ul>', '<h2>Доступность (Accessibility) в UX-дизайне</h2>
<p>Доступность (a11y) гарантирует, что цифровые продукты будут удобны для всех людей, включая лиц с нарушениями зрения, моторики, слуха или когнитивными особенностями.</p>
<h3>Стандарты WCAG</h3>
<p>Руководство по обеспечению доступности веб-контента (WCAG) определяет стандарты цифровой доступности, основанные на четырех принципах (POUR):</p>
<ul>
    <li><strong>Воспринимаемость (Perceivable):</strong> Пользователи должны быть в состоянии воспринимать информацию (например, контрастность текста, альтернативный текст для изображений).</li>
    <li><strong>Управляемость (Operable):</strong> Интерфейсы должны быть управляемыми (например, навигация с клавиатуры, достаточное время для совершения действий).</li>
    <li><strong>Понятность (Understandable):</strong> Контент и управление должны быть просты и понятны.</li>
    <li><strong>Надежность (Robust):</strong> Контент должен быть совместим с ассистивными технологиями (например, программами чтения с экрана — скринридерами).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (137, 35, 'What does ''POUR'' stand for in accessibility guidelines?', 'Что означает аббревиатура ''POUR'' в руководствах по доступности?', '["Practical, Organized, Usable, Read","Perceivable, Operable, Understandable, Robust","Page, Object, User, Resource","Primary, Outline, Utility, Reset"]', '["Practical, Organized, Usable, Read (Практичный, Организованный, Удобный, Читаемый)","Perceivable, Operable, Understandable, Robust (Воспринимаемый, Управляемый, Понятный, Надежный)","Page, Object, User, Resource (Страница, Объект, Пользователь, Ресурс)","Primary, Outline, Utility, Reset (Первичный, Контурный, Вспомогательный, Сброс)"]', 1, 'POUR outlines the four pillars of accessibility guidelines under the WCAG standard.', 'POUR описывает четыре столпа стандартов доступности в рамках стандарта WCAG.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (138, 35, 'What is a key practice for visual accessibility?', 'Какова ключевая практика для визуальной доступности?', '["Using light gray text on white backgrounds","Ensuring sufficient color contrast between text and background","Avoiding images altogether","Using tiny font sizes"]', '["Использование светло-серого текста на белом фоне","Обеспечение достаточного цветового контраста между текстом и фоном","Полный отказ от изображений","Использование крошечных размеров шрифта"]', 1, 'A minimum contrast ratio of 4.5:1 is required for normal text under WCAG AA standards.', 'Минимальное отношение контрастности 4.5:1 требуется для обычного текста в соответствии со стандартами WCAG уровня AA.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (139, 35, 'Why are alternative text (alt text) tags important on images?', 'Почему теги альтернативного текста (alt text) важны для изображений?', '["They make images load faster.","They allow screen readers to describe images to visually impaired users.","They are required by database indexes.","They style the image borders."]', '["Они заставляют изображения загружаться быстрее.","Они позволяют программам чтения с экрана описывать изображения незрячим или слабовидящим пользователям.","Они требуются для индексов базы данных.","Они задают стили границ изображения."]', 1, 'Alt text describes image content to users who rely on assistive screen reader programs.', 'Альтернативный текст описывает содержимое изображения для пользователей, полагающихся на ассистивные программы чтения с экрана.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (140, 35, 'Which user group is helped by design accessibility improvements?', 'Какой группе пользователей помогают улучшения доступности дизайна?', '["Only users with permanent medical disabilities","Everyone, including users in bright sunlight or with temporary injuries","Only software engineers","Only database administrators"]', '["Только пользователям с постоянной медицинской инвалидностью","Всем, включая пользователей на ярком солнце или с временными травмами","Только инженерам-программистам","Только администраторам баз данных"]', 1, 'Accessible design benefits all users, providing curb-cut effects in digital spaces.', 'Доступный дизайн приносит пользу всем пользователям, создавая эффект пандуса в цифровом пространстве.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (36, 9, 'Developer Handoff & Specs', 'Передача спецификаций разработчикам (Developer Handoff)', 1, '<h2>Aligning Design and Engineering</h2>
<p>Developer handoff is the phase where designs are shared with development teams to start coding.</p>
<h3>Handoff Assets</h3>
<p>A successful handoff includes:
<ul>
    <li>High-fidelity mockups with access to design inspection properties (inspect mode).</li>
    <li>User flow diagrams outlining edge cases (e.g. error states, loading animations).</li>
    <li>Interactive prototypes illustrating dynamic animations.</li>
    <li>Design system tokens (colors, margins, font sizes) documented clearly.</li>
</ul></p>', '<h2>Координация дизайна и разработки</h2>
<p>Передача разработки (Developer Handoff) — это этап, на котором дизайн-макеты передаются командам разработчиков для написания кода.</p>
<h3>Ресурсы для передачи (Handoff Assets)</h3>
<p>Успешная передача спецификаций включает:
<ul>
    <li>Высокодетализированные макеты с доступом к свойствам инспектирования (режим inspect).</li>
    <li>Схемы пользовательских сценариев (User Flow), описывающие крайние случаи (например, состояния ошибок, загрузочные анимации).</li>
    <li>Интерактивные прототипы, демонстрирующие динамические анимации.</li>
    <li>Четко задокументированные токены дизайн-системы (цвета, отступы, размеры шрифтов).</li>
</ul></p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (141, 36, 'What is the primary goal of the Developer Handoff phase?', 'Какова основная цель этапа передачи спецификаций (Developer Handoff)?', '["To sell products to users","To deliver all specs, layouts, and assets clearly to engineers","To draft new sitemaps","To host a database migration"]', '["Продажа продуктов пользователям","Четкая доставка всех спецификаций, макетов и графики инженерам","Разработка новых карт сайтов","Проведение миграции базы данных"]', 1, 'Handoff ensures that the engineering team understands the visual layout and interaction requirements.', 'Передача спецификаций гарантирует, что команда инженеров понимает требования к визуальному макету и интерактивному взаимодействию.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (142, 36, 'What are design tokens?', 'Что такое дизайн-токены (Design Tokens)?', '["Virtual currencies used in design apps","Core styling variables (colors, spacing, fonts) stored in a reusable format","HTML elements","Security tokens for database logs"]', '["Виртуальная валюта, используемая в дизайнерских приложениях","Базовые переменные стилей (цвета, отступы, шрифты), хранящиеся в переиспользуемом формате","HTML-элементы","Токены безопасности для логов баз данных"]', 1, 'Design tokens are atomic variables (e.g. HSL values, margin pixels) that keep design and code in sync.', 'Дизайн-токены — это атомарные переменные (например, значения HSL, размеры отступов в пикселях), обеспечивающие синхронизацию дизайна и кода.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (143, 36, 'Why should designers document error and loading states?', 'Почему дизайнерам следует документировать состояния ошибок и загрузки?', '["To make files look larger","Because developers need to build them, and leaving them out forces developer assumptions","They don''t need documenting.","They are part of user personas."]', '["Чтобы файлы выглядели больше по размеру","Потому что разработчикам нужно их создавать, а отсутствие этих состояний заставляет разработчиков строить собственные догадки","Их документирование не требуется.","Они являются частью пользовательских персон."]', 1, 'Documenting edge cases ensures developers don''t have to guess or improvise state behaviors.', 'Документирование крайних случаев гарантирует, что разработчикам не придется угадывать или импровизировать с поведением состояний.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (144, 36, 'Which feature of Figma allows developers to inspect styles and dimensions?', 'Какая функция в Figma позволяет разработчикам инспектировать стили и размеры?', '["Dev Mode / Inspect Tab","Pen Tool","Components Panel","Auto Layout"]', '["Режим разработчика / Вкладка инспектирования (Dev Mode / Inspect)","Инструмент «Перо» (Pen Tool)","Панель компонентов (Components Panel)","Автоматическая разметка (Auto Layout)"]', 0, 'Dev Mode provides developers with measurement guides and CSS/SVG codes for elements.', 'Режим Dev Mode предоставляет разработчикам направляющие для измерений, а также CSS- и SVG-код для элементов.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (10, 3, 'Module 1: Intro to SQL', 'Модуль 1: Введение в SQL', 1);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (37, 10, 'Relational Databases & SQL Basics', 'Реляционные базы данных и основы SQL', 1, '<h2>Understanding Relational Databases</h2>
<p>A relational database organizes data into tables with columns and rows. It uses SQL (Structured Query Language) to interact with this data.</p>
<h3>Tables, Columns, and Rows</h3>
<ul>
    <li><strong>Table:</strong> Represents a collection of related items (e.g. <code>users</code>).</li>
    <li><strong>Column:</strong> Represents a specific field or attribute (e.g. <code>email</code>).</li>
    <li><strong>Row:</strong> A single record in the table (e.g. a specific user''s details).</li>
</ul>
<h3>Basic SQL syntax</h3>
<p>SQL queries are structured statements. The most fundamental statement is:
<pre><code>SELECT * FROM users;</code></pre>
This query retrieves all columns (<code>*</code>) from the <code>users</code> table.</p>', '<h2>Понимание реляционных баз данных</h2>
<p>Реляционная база данных упорядочивает данные в виде таблиц, состоящих из столбцов и строк. Для взаимодействия с этими данными используется SQL (Structured Query Language — язык структурированных запросов).</p>
<h3>Таблицы, столбцы и строки</h3>
<ul>
    <li><strong>Таблица (Table):</strong> Представляет собой коллекцию связанных элементов (например, <code>users</code>).</li>
    <li><strong>Столбец (Column):</strong> Представляет конкретное поле или атрибут (например, <code>email</code>).</li>
    <li><strong>Строка (Row):</strong> Отдельная запись в таблице (например, данные конкретного пользователя).</li>
</ul>
<h3>Базовый синтаксис SQL</h3>
<p>Запросы SQL являются структурированными инструкциями. Самой базовой инструкцией является:
<pre><code>SELECT * FROM users;</code></pre>
Этот запрос извлекает все столбцы (<code>*</code>) из таблицы <code>users</code>.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (145, 37, 'What does SQL stand for?', 'Что означает аббревиатура SQL?', '["Simple Query Language","Structured Query Language","Sequential Queue List","Standard Quick Link"]', '["Simple Query Language","Structured Query Language","Sequential Queue List","Standard Quick Link"]', 1, 'SQL is Structured Query Language, the standardized interface for relational database engines.', 'SQL — это язык структурированных запросов (Structured Query Language), стандартизированный интерфейс для механизмов реляционных баз данных.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (146, 37, 'In a relational database, what is represented by a row?', 'Что представляет собой строка в реляционной базе данных?', '["An attribute field","A database connection","A single record of data","An index configuration"]', '["Поле атрибута","Подключение к базе данных","Один блок записи данных","Конфигурацию индекса"]', 2, 'Rows represent individual entries or records containing values for each table column.', 'Строки представляют собой отдельные записи данных, содержащие значения для каждого столбца таблицы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (147, 37, 'What is the purpose of the asterisk (*) symbol in a SELECT query?', 'Какова цель символа звездочки (*) в запросе SELECT?', '["To filter records containing null","To retrieve all columns from the table","To perform mathematical multiplication","To sort the query results"]', '["Отфильтровать записи, содержащие null","Извлечь все столбцы из таблицы","Выполнить математическое умножение","Отсортировать результаты запроса"]', 1, 'The asterisk serves as a wildcard representing all columns defined in the target table.', 'Звездочка служит подстановочным знаком, представляющим все столбцы, определенные в целевой таблице.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (148, 37, 'Which command is used to read data from a table?', 'Какая команда используется для чтения данных из таблицы?', '["GET","READ","SELECT","FETCH"]', '["GET","READ","SELECT","FETCH"]', 2, 'SELECT is the SQL DML keyword used to query data from one or more database tables.', 'SELECT — это ключевое слово DML в SQL, используемое для запроса данных из одной или нескольких таблиц базы данных.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 37, datetime('now', '-1 hours'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (38, 10, 'SELECT Statement & Filtering', 'Оператор SELECT и фильтрация', 1, '<h2>Querying & Filtering Tables</h2>
<p>Instead of fetching all data, you typically want to select specific columns and filter results based on certain conditions.</p>
<h3>Selecting Specific Columns</h3>
<p>To retrieve only the names and emails of users, specify the columns in the select statement:</p>
<pre><code>SELECT name, email FROM users;</code></pre>
<h3>Filtering with WHERE</h3>
<p>The <code>WHERE</code> clause is used to filter records. Only records that fulfill the condition are returned.</p>
<pre><code>SELECT * FROM courses WHERE category = ''Programming'';</code></pre>
<p>Conditions can use standard comparison operators (<code>=</code>, <code>&gt;</code>, <code>&lt;</code>, <code>&gt;=</code>, <code>&lt;=</code>, <code>&lt;&gt;</code>).</p>', '<h2>Запросы к таблицам и фильтрация</h2>
<p>Вместо извлечения всех данных вам обычно требуется выбрать определенные столбцы и отфильтровать результаты по некоторым условиям.</p>
<h3>Выбор определенных столбцов</h3>
<p>Чтобы получить только имена и адреса электронной почты пользователей, укажите имена столбцов в инструкции SELECT:</p>
<pre><code>SELECT name, email FROM users;</code></pre>
<h3>Фильтрация с помощью WHERE</h3>
<p>Предложение <code>WHERE</code> используется для фильтрации записей. Возвращаются только те записи, которые удовлетворяют условию.</p>
<pre><code>SELECT * FROM courses WHERE category = ''Programming'';</code></pre>
<p>В условиях могут использоваться стандартные операторы сравнения (<code>=</code>, <code>&gt;</code>, <code>&lt;</code>, <code>&gt;=</code>, <code>&lt;=</code>, <code>&lt;&gt;</code>).</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (149, 38, 'Which clause is used to filter query results based on conditions?', 'Какое предложение используется для фильтрации результатов запроса на основе условий?', '["FROM","WHERE","GROUP BY","ORDER BY"]', '["FROM","WHERE","GROUP BY","ORDER BY"]', 1, 'The WHERE clause restricts rows returned by applying search conditions.', 'Предложение WHERE ограничивает возвращаемые строки путем применения условий поиска.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (150, 38, 'How do you select only the ''title'' column from a ''courses'' table?', 'Как выбрать только столбец ''title'' из таблицы ''courses''?', '["GET title FROM courses;","SELECT title FROM courses;","SELECT * FROM courses.title;","SELECT (title) FROM courses;"]', '["GET title FROM courses;","SELECT title FROM courses;","SELECT * FROM courses.title;","SELECT (title) FROM courses;"]', 1, 'Listing the column name directly after SELECT limits the output to that field.', 'Указание имени столбца непосредственно после SELECT ограничивает вывод этим полем.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (151, 38, 'Which SQL operator represents ''not equal to'' in most SQL dialects?', 'Какой оператор SQL представляет собой «не равно» в большинстве диалектов SQL?', '["!=","<>","Both != and <> are widely supported.","not="]', '["!=","<>","И !=, и <> широко поддерживаются.","not="]', 2, 'While <> is the ANSI standard, != is supported by almost all major modern relational engines.', 'Хотя стандарт ANSI предусматривает использование <>, оператор != поддерживается почти всеми основными современными реляционными СУБД.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (152, 38, 'What is the return type of a SELECT query statement?', 'Каков тип возвращаемого значения для инструкции SQL SELECT?', '["A JSON array string","A table of rows and columns (result set)","A single string value","A boolean confirmation"]', '["Строка массива JSON","Таблица строк и столбцов (набор результатов / result set)","Одно строковое значение","Булево подтверждение"]', 1, 'SELECT queries yield a structured tabular result set reflecting matching schema fields.', 'Запросы SELECT возвращают структурированный табличный набор результатов, отражающий подходящие поля схемы.');
INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, 38, datetime('now', '-1 hours'));
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (39, 10, 'Logical Operators & String Matching', 'Логические операторы и сопоставление строк', 1, '<h2>Complex Queries & Wildcards</h2>
<p>To query databases effectively, you can combine multiple filtering rules and look for text patterns.</p>
<h3>Logical Operators (AND, OR, NOT)</h3>
<p>You can combine conditions using:
<ul>
    <li><code>AND</code>: All conditions must be true.</li>
    <li><code>OR</code>: At least one condition must be true.</li>
    <li><code>NOT</code>: Inverts the condition.</li>
</ul></p>
<pre><code>SELECT * FROM courses 
WHERE category = ''Programming'' AND duration_minutes &gt;= 300;
</code></pre>
<h3>Pattern Matching (LIKE)</h3>
<p>The <code>LIKE</code> operator is used inside the <code>WHERE</code> clause to search for patterns. The percent sign (<code>%</code>) acts as a wildcard representing zero, one, or multiple characters.</p>
<pre><code>-- Find names starting with ''A''
SELECT * FROM users WHERE name LIKE ''A%'';
</code></pre>', '<h2>Сложные запросы и подстановочные знаки (wildcards)</h2>
<p>Для эффективного выполнения запросов к базам данных вы можете объединять несколько правил фильтрации и искать текстовые шаблоны.</p>
<h3>Логические операторы (AND, OR, NOT)</h3>
<p>Вы можете комбинировать условия, используя:
<ul>
    <li><code>AND</code>: Все условия должны быть истинными.</li>
    <li><code>OR</code>: По крайней мере одно условие должно быть истинным.</li>
    <li><code>NOT</code>: Инвертирует условие.</li>
</ul></p>
<pre><code>SELECT * FROM courses 
WHERE category = ''Programming'' AND duration_minutes &gt;= 300;
</code></pre>
<h3>Сопоставление шаблонов (LIKE)</h3>
<p>Оператор <code>LIKE</code> используется внутри предложения <code>WHERE</code> для поиска по шаблону. Символ процента (<code>%</code>) выступает в роли подстановочного знака, представляющего ноль, один или несколько символов.</p>
<pre><code>-- Поиск имен, начинающихся на букву ''A''
SELECT * FROM users WHERE name LIKE ''A%'';
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (153, 39, 'Which keyword combines two conditions requiring both to evaluate to true?', 'Какое ключевое слово объединяет два условия, требуя истинности обоих для выполнения запроса?', '["OR","AND","ADD","UNION"]', '["OR","AND","ADD","UNION"]', 1, 'AND returns rows only when all specified criteria are satisfied.', 'Оператор AND возвращает строки только тогда, когда все указанные условия соблюдены.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (154, 39, 'What does the SQL query SELECT * FROM users WHERE name LIKE ''%son'' do?', 'Что делает SQL-запрос SELECT * FROM users WHERE name LIKE ''%son''?', '["Finds names containing the letters ''son'' anywhere","Finds names that end exactly with ''son''","Finds names starting with ''son''","Finds names that do not contain ''son''"]', '["Находит имена, содержащие буквы ''son'' в любом месте","Находит имена, которые заканчиваются строго на ''son''","Находит имена, начинающиеся на ''son''","Находит имена, которые не содержат ''son''"]', 1, 'The % wildcard at the beginning matches any prefix, meaning the string must end with ''son''.', 'Подстановочный знак % в начале соответствует любому префиксу, что означает, что строка должна заканчиваться на ''son''.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (155, 39, 'How does the OR operator behave in SQL?', 'Как ведет себя оператор OR в SQL?', '["It requires both conditions to be false.","It requires all conditions to be true.","It returns rows if any of the conditions are true.","It returns rows only if exactly one condition is true."]', '["Требует ложности обоих условий.","Требует истинности всех условий.","Возвращает строки, если хотя бы одно из условий истинно.","Возвращает строки только тогда, когда строго одно условие истинно."]', 2, 'OR matches records where at least one condition is verified.', 'OR находит записи, в которых подтверждено хотя бы одно условие.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (156, 39, 'Which character is the standard multi-character wildcard for the LIKE operator?', 'Какой символ является стандартным подстановочным знаком для нескольких символов в операторе LIKE?', '["*","?","%","_"]', '["*","?","%","_"]', 2, 'The percent sign (%) represents zero or more characters in standard SQL LIKE filters.', 'Символ процента (%) представляет собой ноль или более символов в стандартных фильтрах LIKE в SQL.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (40, 10, 'Sorting & Limiting Queries', 'Сортировка и ограничение результатов запросов', 1, '<h2>Ordering and Constraining Outputs</h2>
<p>When displaying lists of data (like leaderboards or course catalogs), you need to sort results and limit the volume returned.</p>
<h3>Ordering Results (ORDER BY)</h3>
<p>The <code>ORDER BY</code> clause sorts the result set in ascending (<code>ASC</code>, default) or descending (<code>DESC</code>) order.</p>
<pre><code>-- Sort users by XP from highest to lowest
SELECT * FROM users ORDER BY xp DESC;
</code></pre>
<h3>Limiting Results (LIMIT)</h3>
<p>The <code>LIMIT</code> clause specifies the maximum number of records to return. It is crucial for paginating search results.</p>
<pre><code>-- Get top 5 users by XP
SELECT * FROM users ORDER BY xp DESC LIMIT 5;
</code></pre>', '<h2>Сортировка и ограничение вывода</h2>
<p>При отображении списков данных (таких как таблицы лидеров или каталоги курсов) вам необходимо сортировать результаты и ограничивать объем возвращаемых данных.</p>
<h3>Сортировка результатов (ORDER BY)</h3>
<p>Предложение <code>ORDER BY</code> сортирует результирующий набор в порядке возрастания (<code>ASC</code>, по умолчанию) или убывания (<code>DESC</code>).</p>
<pre><code>-- Сортировка пользователей по XP от наибольшего к наименьшему
SELECT * FROM users ORDER BY xp DESC;
</code></pre>
<h3>Ограничение результатов (LIMIT)</h3>
<p>Предложение <code>LIMIT</code> указывает максимальное количество возвращаемых записей. Это крайне важно для постраничного вывода (пагинации) результатов поиска.</p>
<pre><code>-- Получить топ-5 пользователей по XP
SELECT * FROM users ORDER BY xp DESC LIMIT 5;
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (157, 40, 'Which clause is used to sort query result records?', 'Какое предложение используется для сортировки записей результатов запроса?', '["SORT BY","ORDER BY","GROUP BY","ARRANGE"]', '["SORT BY","ORDER BY","GROUP BY","ARRANGE"]', 1, 'ORDER BY tells the database to sort the returned dataset rows based on values in specified columns.', 'Инструкция ORDER BY указывает базе данных отсортировать строки возвращаемого набора данных на основе значений в указанных столбцах.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (158, 40, 'What is the default sorting direction of ORDER BY?', 'Какое направление сортировки является направлением по умолчанию для ORDER BY?', '["Descending (DESC)","Ascending (ASC)","Alphabetical only","Random order"]', '["По убыванию (DESC)","По возрастанию (ASC)","Только в алфавитном порядке","В случайном порядке"]', 1, 'By default, databases sort values in ascending (lowest to highest) order.', 'По умолчанию базы данных сортируют значения по возрастанию (от меньшего к большему).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (159, 40, 'How do you limit the query output to exactly 10 rows?', 'Как ограничить вывод запроса ровно 10 строками?', '["LIMIT 10","MAX 10","COUNT 10","TOP 10"]', '["LIMIT 10","MAX 10","COUNT 10","TOP 10"]', 0, 'The LIMIT clause restricts the maximum rows returned to the specified number.', 'Предложение LIMIT ограничивает максимальное количество возвращаемых строк указанным числом.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (160, 40, 'What is the result of combining ORDER BY score DESC LIMIT 1?', 'Каков результат сочетания ORDER BY score DESC LIMIT 1?', '["The row with the lowest score","The row with the highest score","A random record","An error"]', '["Строка с наименьшим значением score","Строка с наибольшим значением score","Случайная запись","Ошибка"]', 1, 'Sorting descending puts the highest score first, and LIMIT 1 isolates that single highest record.', 'Сортировка по убыванию помещает наивысший балл на первое место, а LIMIT 1 выделяет эту единственную запись с максимальным баллом.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (11, 3, 'Module 2: Joins & Relations', 'Модуль 2: Объединения (Joins) и связи', 2);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (41, 11, 'Relational Database Modeling', 'Моделирование реляционных баз данных', 1, '<h2>Modeling Database Relationships</h2>
<p>To avoid repeating data, relational databases split information into separate tables. We connect these tables using relationships.</p>
<h3>Types of Relationships</h3>
<ul>
    <li><strong>One-to-One (1:1):</strong> Each record in Table A relates to exactly one record in Table B (e.g. <code>users</code> and <code>user_settings</code>).</li>
    <li><strong>One-to-Many (1:N):</strong> Each record in Table A can relate to multiple records in Table B (e.g. one <code>course</code> has many <code>lessons</code>).</li>
    <li><strong>Many-to-Many (N:M):</strong> Multiple records in Table A relate to multiple records in Table B. This is implemented using a **junction table** (e.g. <code>users</code> and <code>courses</code> are linked via a <code>enrollments</code> table).</li>
</ul>', '<h2>Моделирование связей в базах данных</h2>
<p>Чтобы избежать дублирования данных, реляционные базы данных разделяют информацию на отдельные таблицы. Мы связываем эти таблицы с помощью отношений.</p>
<h3>Типы связей (отношений)</h3>
<ul>
    <li><strong>Один к одному (1:1):</strong> Каждая запись в таблице А связана ровно с одной записью в таблице Б (например, <code>users</code> и <code>user_settings</code>).</li>
    <li><strong>Один ко многим (1:N):</strong> Каждая запись в таблице А может быть связана с несколькими записями в таблице Б (например, один курс <code>course</code> содержит много уроков <code>lessons</code>).</li>
    <li><strong>Многие ко многим (N:M):</strong> Несколько записей в таблице А могут быть связаны со множеством записей в таблице Б. Это реализуется с помощью **связующей (промежуточной) таблицы** (например, пользователи <code>users</code> и курсы <code>courses</code> связаны через таблицу регистраций <code>enrollments</code>).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (161, 41, 'Which structure connects a many-to-many (N:M) relationship?', 'Какая структура связывает отношение многие ко многим (N:M)?', '["A foreign key in both tables pointing to each other","A junction (or join) table containing references to both tables","A primary key index","An array column type"]', '["Внешний ключ в обеих таблицах, указывающий друг на друга","Промежуточная связующая таблица (junction table), содержащая ссылки на обе таблицы","Индекс первичного ключа","Тип столбца в виде массива"]', 1, 'Junction tables break many-to-many relations into two one-to-many relations, tracking valid pairs.', 'Связующие таблицы разбивают отношения многие ко многим на два отношения один ко многим, фиксируя допустимые пары идентификаторов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (162, 41, 'What is a 1-to-N relationship?', 'Что такое связь 1 ко многим (1-to-N)?', '["A relationship where one record relates to many records in another table","A relationship where each record matches exactly one other","A database connection with multiple host servers","A table containing only numerical records"]', '["Отношение, в котором одна запись связана со множеством записей в другой таблице","Отношение, в котором каждая запись точно соответствует одной другой","Подключение к базе данных с несколькими хост-серверами","Таблица, содержащая только числовые записи"]', 0, 'One-to-many means a parent record can have multiple child records, but each child has only one parent.', 'Связь один ко многим означает, что родительская запись может иметь несколько дочерних записей, но каждая дочерняя запись имеет только одного родителя.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (163, 41, 'Why do relational databases split data across tables instead of storing everything in one sheet?', 'Почему реляционные базы данных разделяют данные по таблицам вместо хранения всего в одной таблице?', '["To slow down table access","To enforce structure, reduce data redundancy, and improve integrity","To save screen space","It is required by programming shells"]', '["Чтобы замедлить доступ к таблицам","Чтобы гарантировать структуру, снизить избыточность данных и улучшить целостность данных","Чтобы сэкономить место на экране","Это требуется программным оболочкам выполнения"]', 1, 'Normalization splits data to avoid anomalies when updating records and ensure consistency.', 'Нормализация разделяет данные для предотвращения аномалий при обновлении записей и обеспечения их согласованности.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (164, 41, 'Which of the following is a classic 1-to-N relationship example?', 'Что из перечисленного является классическим примером отношения один ко многим (1-to-N)?', '["User to settings profile","Course to lessons","Students to classes","Product to category (if multiple categories allowed)"]', '["Пользователь к профилю его настроек","Курс к его урокам","Студенты к учебным классам","Товар к категории (если разрешено несколько категорий)"]', 1, 'A course contains multiple lessons, but each specific lesson belongs to exactly one course.', 'Курс содержит несколько уроков, но каждый конкретный урок принадлежит ровно одному курсу.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (42, 11, 'INNER JOIN syntax & use cases', 'Синтаксис и сценарии использования INNER JOIN', 1, '<h2>Querying Linked Tables</h2>
<p>To combine data from two or more tables based on a related column, we use the <code>JOIN</code> statement.</p>
<h3>INNER JOIN</h3>
<p>An <code>INNER JOIN</code> selects records that have matching values in both tables. If a row in Table A doesn''t have a matching key in Table B, it is excluded from the results.</p>
<pre><code>SELECT lessons.title, modules.title
FROM lessons
INNER JOIN modules ON lessons.module_id = modules.id;
</code></pre>
<p>The <code>ON</code> keyword specifies the primary and foreign keys used to link the records.</p>', '<h2>Запросы к связанным таблицам</h2>
<p>Для объединения данных из двух или более таблиц на основе связанного столбца используется оператор <code>JOIN</code>.</p>
<h3>INNER JOIN (Внутреннее объединение)</h3>
<p>Объединение <code>INNER JOIN</code> выбирает записи, которые имеют совпадающие значения в обеих таблицах. Если строка в таблице А не имеет соответствующего ключа в таблице Б, она исключается из результатов.</p>
<pre><code>SELECT lessons.title, modules.title
FROM lessons
INNER JOIN modules ON lessons.module_id = modules.id;
</code></pre>
<p>Ключевое слово <code>ON</code> указывает первичный и внешний ключи, используемые для связывания записей.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (165, 42, 'What does an INNER JOIN return?', 'Что возвращает INNER JOIN?', '["All rows from both tables regardless of matches","Only rows that have matching values in both tables","All rows from the left table and matching rows from the right","An error if any row is missing a match"]', '["Все строки из обеих таблиц независимо от совпадений","Только строки, которые имеют совпадающие значения в обеих таблицах","Все строки из левой таблицы и совпадающие строки из правой","Ошибку, если для какой-либо строки отсутствует совпадение"]', 1, 'INNER JOIN returns only the intersection of records where the join condition evaluates to true.', 'INNER JOIN возвращает только пересечение записей, для которых условие объединения оценивается как истинное.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (166, 42, 'What is the purpose of the ON keyword in a JOIN query?', 'Какова цель ключевого слова ON в запросе JOIN?', '["It specifies the tables to load.","It defines the match condition linking primary and foreign key columns.","It sorts the joined results.","It enables database caching."]', '["Оно указывает таблицы для загрузки.","Оно определяет условие сопоставления, связывающее столбцы первичного и внешнего ключей.","Оно сортирует объединенные результаты.","Оно включает кэширование базы данных."]', 1, 'The ON clause tells the database engine which columns to match when merging table rows.', 'Выражение ON сообщает механизму базы данных, какие столбцы сопоставлять при объединении строк таблиц.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (167, 42, 'In the query: SELECT * FROM T1 INNER JOIN T2 ON T1.id = T2.t1_id. Which field represents the foreign key?', 'В запросе: SELECT * FROM T1 INNER JOIN T2 ON T1.id = T2.t1_id. Какое поле представляет собой внешний ключ?', '["T1.id","T2.t1_id","Both are foreign keys.","Neither, both are primary keys."]', '["T1.id","T2.t1_id","Оба поля являются внешними ключами.","Ни одно из них, оба поля являются первичными ключами."]', 1, 'T2.t1_id references the primary key id in T1, making T2.t1_id the foreign key.', 'Поле T2.t1_id ссылается на первичный ключ id в таблице T1, что делает T2.t1_id внешним ключом.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (168, 42, 'Does the order of tables in an INNER JOIN query change the resulting matched rows?', 'Изменяет ли порядок таблиц в запросе INNER JOIN результирующие совпадающие строки?', '["Yes, completely different rows are returned.","No, it yields the exact same matched logical records.","Only in SQLite.","Only if tables have sorting applied."]', '["Да, возвращаются совершенно другие строки.","Нет, возвращаются те же самые логические записи.","Только в SQLite.","Только если к таблицам применена сортировка."]', 1, 'Inner joins are commutative; switching the tables changes the column ordering in the output, but not the set of matched records.', 'Внутренние объединения коммутативны; перестановка таблиц изменяет порядок столбцов в выводе, но не сам набор сопоставленных записей.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (43, 11, 'LEFT/RIGHT/FULL JOIN syntax', 'Синтаксис LEFT/RIGHT/FULL JOIN', 1, '<h2>Understanding Outer Joins</h2>
<p>Outer joins let you retrieve data even when there are no matching records in one of the joined tables.</p>
<h3>LEFT JOIN</h3>
<p>A <code>LEFT JOIN</code> (or <code>LEFT OUTER JOIN</code>) returns all records from the left table, and the matched records from the right table. If there is no match, the right side returns <code>NULL</code> values.</p>
<pre><code>-- Find all users and any progress notes they wrote (even if they wrote none)
SELECT users.name, notes.content
FROM users
LEFT JOIN notes ON users.id = notes.user_id;
</code></pre>
<h3>RIGHT JOIN & FULL JOIN</h3>
<ul>
    <li><strong>RIGHT JOIN:</strong> Returns all records from the right table, and matching records from the left. (Not supported in SQLite).</li>
    <li><strong>FULL OUTER JOIN:</strong> Returns all records when there is a match in either left or right table. (Not supported in standard SQLite).</li>
</ul>', '<h2>Понимание внешних объединений (Outer Joins)</h2>
<p>Внешние объединения позволяют получать данные даже тогда, когда в одной из объединяемых таблиц нет совпадающих записей.</p>
<h3>LEFT JOIN (Левое объединение)</h3>
<p>Объединение <code>LEFT JOIN</code> (или <code>LEFT OUTER JOIN</code>) возвращает все записи из левой таблицы и соответствующие записи из правой таблицы. Если совпадений нет, то поля правой таблицы будут содержать значения <code>NULL</code>.</p>
<pre><code>-- Найти всех пользователей и любые заметки о прогрессе, которые они написали (даже если они ничего не написали)
SELECT users.name, notes.content
FROM users
LEFT JOIN notes ON users.id = notes.user_id;
</code></pre>
<h3>RIGHT JOIN и FULL JOIN</h3>
<ul>
    <li><strong>RIGHT JOIN:</strong> Возвращает все записи из правой таблицы и совпадающие записи из левой. (Не поддерживается в SQLite).</li>
    <li><strong>FULL OUTER JOIN:</strong> Возвращает все записи при наличии совпадений в любой из левой или правой таблиц. (Не поддерживается в стандартной SQLite).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (169, 43, 'What will the right-side columns contain in a LEFT JOIN query if no match is found?', 'Что будут содержать столбцы правой стороны в запросе LEFT JOIN, если совпадение не найдено?', '["An empty string","0","NULL","The query crashes."]', '["Пустую строку","0","NULL","Запрос завершится с ошибкой (аварийно)."]', 2, 'If a left-row matches no right-row, the right columns are filled with SQL NULL values.', 'Если строка левой таблицы не соответствует ни одной строке правой таблицы, столбцы правой таблицы заполняются значениями SQL NULL.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (170, 43, 'Which JOIN types are NOT natively supported in SQLite?', 'Какие типы JOIN нативно НЕ поддерживаются в SQLite?', '["INNER JOIN and LEFT JOIN","RIGHT JOIN and FULL OUTER JOIN","CROSS JOIN","All outer joins"]', '["INNER JOIN и LEFT JOIN","RIGHT JOIN и FULL OUTER JOIN","CROSS JOIN","Все внешние объединения (outer joins)"]', 1, 'SQLite lacks native engines for RIGHT JOIN and FULL OUTER JOIN, requiring UNION workarounds.', 'В SQLite отсутствует встроенная поддержка RIGHT JOIN и FULL OUTER JOIN, требуя использования обходных решений с UNION.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (171, 43, 'If you have 10 users, and only 3 have written notes, how many rows will: ''users LEFT JOIN notes'' return (assuming 1 note per user)?', 'Если у вас есть 10 пользователей и только 3 написали заметки, сколько строк вернет запрос ''users LEFT JOIN notes'' (предполагая 1 заметку на пользователя)?', '["3 rows","7 rows","10 rows","13 rows"]', '["3 строки","7 строк","10 строк","13 строк"]', 2, 'LEFT JOIN preserves all 10 rows from the left (users) table, filling notes fields with NULL for the 7 users without notes.', 'LEFT JOIN сохраняет все 10 строк из левой таблицы (users), заполняя поля заметок значениями NULL для 7 пользователей без заметок.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (172, 43, 'Why is a LEFT JOIN preferred over an INNER JOIN when querying course completion statuses?', 'Почему LEFT JOIN предпочтительнее INNER JOIN при запросе статусов завершения курсов?', '["Because it is faster.","To include students who have not completed any courses yet (returning NULL) instead of filtering them out.","Because it forces index queries.","Because it is more secure."]', '["Потому что это быстрее.","Чтобы включить студентов, которые еще не завершили ни одного курса (возвращая NULL), вместо их фильтрации.","Потому что это заставляет использовать запросы по индексам.","Потому что это более безопасно."]', 1, 'Inner joining would omit any student with 0 completed courses. Left join ensures every student remains visible in the reports.', 'Внутреннее объединение (inner join) исключило бы любого студента с 0 завершенных курсов. Левое объединение гарантирует, что каждый студент останется видимым в отчетах.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (44, 11, 'Combining Multiple Joins', 'Комбинирование нескольких объединений', 1, '<h2>Complex Queries: Multi-table Joins</h2>
<p>Often, data is spread across three or more tables. You can chain multiple JOIN clauses in a single query to build complex datasets.</p>
<p>For example, to list the username, the course title they studied, and the specific lesson title they completed:</p>
<pre><code>SELECT users.name, courses.title, lessons.title
FROM progress
INNER JOIN users ON progress.user_id = users.id
INNER JOIN lessons ON progress.lesson_id = lessons.id
INNER JOIN modules ON lessons.module_id = modules.id
INNER JOIN courses ON modules.course_id = courses.id;
</code></pre>
<p>Each JOIN adds another table to the query context, letting you cross-reference primary and foreign keys sequentially.</p>', '<h2>Сложные запросы: объединение нескольких таблиц</h2>
<p>Часто данные распределены по трем или более таблицам. Вы можете создавать цепочки из нескольких предложений JOIN в одном запросе для формирования сложных наборов данных.</p>
<p>Например, чтобы получить список имен пользователей, названий курсов, которые они изучали, и конкретных названий уроков, которые они завершили:</p>
<pre><code>SELECT users.name, courses.title, lessons.title
FROM progress
INNER JOIN users ON progress.user_id = users.id
INNER JOIN lessons ON progress.lesson_id = lessons.id
INNER JOIN modules ON lessons.module_id = modules.id
INNER JOIN courses ON modules.course_id = courses.id;
</code></pre>
<p>Каждое предложение JOIN добавляет еще одну таблицу в контекст запроса, позволяя последовательно сопоставлять первичные и внешние ключи.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (173, 44, 'How do you join three tables (A, B, and C) in a single query?', 'Как объединить три таблицы (А, Б и В) в одном запросе?', '["By nesting SELECT queries in variables","By writing two consecutive JOIN clauses with respective ON criteria","By listing tables comma-separated without ON keys","SQL only supports joining two tables at a time."]', '["Путем вложения запросов SELECT в переменные","Путем написания двух последовательных предложений JOIN с соответствующими условиями ON","Путем перечисления таблиц через запятую без указания ключей ON","SQL поддерживает объединение только двух таблиц за раз."]', 1, 'You can write as many JOIN statements as necessary, each specifying its own matching ON parameters.', 'Вы можете написать столько инструкций JOIN, сколько необходимо, указывая для каждой свои параметры соответствия ON.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (174, 44, 'What is a common performance risk of joining too many tables in one query?', 'Каков общий риск для производительности при объединении слишком большого количества таблиц в одном запросе?', '["The query returns duplicates automatically.","It increases database CPU/memory consumption and query latency.","It locks users out of the site.","It corrupts the database schemas."]', '["Запрос автоматически возвращает дубликаты.","Это увеличивает потребление ресурсов процессора/памяти базы данных и задержку выполнения запроса.","Это блокирует доступ пользователей к сайту.","Это повреждает схемы базы данных."]', 1, 'Every join increases search complexity. Overuse without proper indexing slows down database queries.', 'Каждое объединение увеличивает сложность поиска. Избыточное использование без надлежащих индексов замедляет выполнение запросов к базе данных.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (175, 44, 'In a query joining users, progress, and lessons, which table acts as the junction connecting users to lessons?', 'В запросе, объединяющем таблицы users, progress и lessons, какая таблица выступает в роли промежуточной связи пользователей с уроками?', '["users","lessons","progress","None, they connect directly."]', '["users","lessons","progress","Никакая, они соединяются напрямую."]', 2, 'The progress table records progress for a specific user_id and lesson_id, serving as the link.', 'Таблица progress фиксирует прогресс для конкретных user_id и lesson_id, выполняя роль связующего звена.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (176, 44, 'Can you mix INNER JOIN and LEFT JOIN in the same SQL statement?', 'Можно ли смешивать INNER JOIN и LEFT JOIN в одной инструкции SQL?', '["No, it causes syntax errors.","Yes, they can be combined sequentially.","Only inside subqueries.","Only if using aliases."]', '["Нет, это вызывает синтаксические ошибки.","Да, их можно объединять последовательно.","Только внутри подзапросов.","Только при использовании псевдонимов (aliases)."]', 1, 'Yes, you can mix join types depending on what data needs to be preserved or filtered.', 'Да, вы можете смешивать типы объединений в зависимости от того, какие данные необходимо сохранить, а какие — отфильтровать.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (12, 3, 'Module 3: Aggregations', 'Модуль 3: Агрегатные функции', 3);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (45, 12, 'Aggregate Functions (COUNT, SUM, AVG)', 'Агрегатные функции (COUNT, SUM, AVG)', 1, '<h2>Summarizing Data</h2>
<p>Aggregate functions perform a calculation on a set of values and return a single value representing the summary.</p>
<h3>Essential Aggregates</h3>
<ul>
    <li><code>COUNT(column)</code>: Returns the number of rows matching the query.</li>
    <li><code>SUM(column)</code>: Returns the total sum of a numeric column.</li>
    <li><code>AVG(column)</code>: Returns the average value of a numeric column.</li>
    <li><code>MIN(column)</code> / <code>MAX(column)</code>: Returns the lowest or highest value.</li>
</ul>
<pre><code>-- Calculate average XP of all users
SELECT AVG(xp) FROM users;
</code></pre>', '<h2>Агрегирование данных</h2>
<p>Агрегатные функции выполняют вычисления на наборе значений и возвращают одно результирующее значение.</p>
<h3>Основные агрегатные функции</h3>
<ul>
    <li><code>COUNT(column)</code>: Возвращает количество строк, соответствующих запросу.</li>
    <li><code>SUM(column)</code>: Возвращает общую сумму числового столбца.</li>
    <li><code>AVG(column)</code>: Возвращает среднее значение числового столбца.</li>
    <li><code>MIN(column)</code> / <code>MAX(column)</code>: Возвращает наименьшее или наибольшее значение.</li>
</ul>
<pre><code>-- Вычисление среднего уровня XP всех пользователей
SELECT AVG(xp) FROM users;
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (177, 45, 'Which aggregate function calculates the total sum of a numeric column?', 'Какая агрегатная функция вычисляет общую сумму значений числового столбца?', '["COUNT()","SUM()","ADD()","TOTAL()"]', '["COUNT()","SUM()","ADD()","TOTAL()"]', 1, 'SUM() adds up all non-NULL values within the queried records.', 'Функция SUM() складывает все значения, отличные от NULL, в запрошенных записях.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (178, 45, 'What does COUNT(*) count?', 'Что подсчитывает функция COUNT(*)?', '["Only columns containing numbers","All rows matching the query criteria, including those with NULL values","Only unique values","The number of active users"]', '["Только столбцы, содержащие числа","Все строки, соответствующие критериям запроса, включая строки со значениями NULL","Только уникальные значения","Количество активных пользователей"]', 1, 'COUNT(*) counts total matched rows, disregarding whether individual columns contain NULL.', 'COUNT(*) подсчитывает общее число совпавших строк, не обращая внимания на то, содержат ли отдельные столбцы значение NULL.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (179, 45, 'How do you find the highest XP score in the users table?', 'Как найти наивысший балл XP в таблице пользователей users?', '["SELECT MAX(xp) FROM users;","SELECT TOP(xp) FROM users;","SELECT HIGH(xp) FROM users;","SELECT SUM(xp) FROM users;"]', '["SELECT MAX(xp) FROM users;","SELECT TOP(xp) FROM users;","SELECT HIGH(xp) FROM users;","SELECT SUM(xp) FROM users;"]', 0, 'MAX() scans the column and extracts the highest value.', 'Функция MAX() сканирует столбец и извлекает наибольшее значение.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (180, 45, 'Do aggregate functions like AVG() include NULL values in their calculation?', 'Включают ли агрегатные функции, такие как AVG(), значения NULL в свои вычисления?', '["Yes, they treat NULL as 0.","No, they ignore NULL values entirely, reducing the count divisor.","Yes, they return NULL if any row is NULL.","It depends on the table indexes."]', '["Да, они обрабатывают NULL как 0.","Нет, они полностью игнорируют значения NULL, уменьшая делитель количества записей.","Да, они возвращают NULL, если хотя бы одна строка содержит NULL.","Это зависит от индексов таблицы."]', 1, 'SQL aggregates discard NULL records, so AVG() divides the sum of non-NULLs by the count of non-NULLs.', 'Агрегаты SQL отбрасывают записи со значением NULL, поэтому AVG() делит сумму значений, отличных от NULL, на количество записей, отличных от NULL.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (46, 12, 'Grouping Results with GROUP BY', 'Группировка результатов с помощью GROUP BY', 1, '<h2>Grouping Data Rows</h2>
<p>The <code>GROUP BY</code> statement groups rows that have the same values into summary rows, like "find the number of courses in each category".</p>
<p>It is almost always used alongside aggregate functions (<code>COUNT</code>, <code>SUM</code>, <code>AVG</code>, etc.) to summarize subgroups.</p>
<pre><code>-- Count courses in each category
SELECT category, COUNT(*) 
FROM courses 
GROUP BY category;
</code></pre>
<p>Every column selected that is not wrapped in an aggregate function **must** be listed in the <code>GROUP BY</code> clause.</p>', '<h2>Группировка строк данных</h2>
<p>Инструкция <code>GROUP BY</code> группирует строки с одинаковыми значениями в итоговые строки, например «найти количество курсов в каждой категории».</p>
<p>Она почти всегда используется вместе с агрегатными функциями (<code>COUNT</code>, <code>SUM</code>, <code>AVG</code> и т. д.) для суммирования подгрупп.</p>
<pre><code>-- Подсчет количества курсов в каждой категории
SELECT category, COUNT(*) 
FROM courses 
GROUP BY category;
</code></pre>
<p>Каждый выбранный столбец, который не обернут в агрегатную функцию, **должен** быть указан в предложении <code>GROUP BY</code>.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (181, 46, 'What is the primary purpose of the GROUP BY clause?', 'Какова основная цель предложения GROUP BY?', '["Sorting rows alphabetically","Grouping rows sharing the same column value to perform aggregates on them","Filtering rows based on strings","Joining multiple tables"]', '["Сортировка строк по алфавиту","Группировка строк с одинаковым значением столбца для выполнения на них агрегации","Фильтрация строк по текстовым значениям","Объединение нескольких таблиц"]', 1, 'GROUP BY partitions rows into sub-collections, allowing aggregates to calculate values per group.', 'GROUP BY разделяет строки на подколлекции, позволяя агрегатным функциям вычислять значения для каждой группы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (182, 46, 'If a column is selected but NOT aggregated, where must it appear?', 'Если столбец выбран, но НЕ агрегирован, где он должен быть указан?', '["In the WHERE clause","In the GROUP BY clause","In the ORDER BY clause","It cannot be selected."]', '["В предложении WHERE","В предложении GROUP BY","В предложении ORDER BY","Он не может быть выбран."]', 1, 'Standard SQL requires any unaggregated select column to be declared in the GROUP BY clause.', 'Стандартный SQL требует, чтобы любой неагрегированный столбец выборки был объявлен в предложении GROUP BY.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (183, 46, 'What is the output of grouping by a column that contains NULL values?', 'Каков результат группировки по столбцу, содержащему значения NULL?', '["The query fails.","NULL values are ignored completely.","All rows with NULL are grouped together into a single group.","NULL is treated as 0."]', '["Запрос завершается ошибкой.","Значения NULL полностью игнорируются.","Все строки со значением NULL группируются в одну общую строку.","NULL обрабатывается как 0."]', 2, 'NULL is treated as a valid grouping key, placing all NULL rows in one summary row.', 'NULL обрабатывается как допустимый ключ группировки, помещая все строки со значением NULL в одну итоговую строку.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (184, 46, 'Which query correctly counts users per level?', 'Какой запрос правильно подсчитывает количество пользователей для каждого уровня?', '["SELECT level, COUNT(*) FROM users GROUP BY level;","SELECT level, SUM(*) FROM users;","SELECT COUNT(level) FROM users;","SELECT level FROM users GROUP BY xp;"]', '["SELECT level, COUNT(*) FROM users GROUP BY level;","SELECT level, SUM(*) FROM users;","SELECT COUNT(level) FROM users;","SELECT level FROM users GROUP BY xp;"]', 0, 'Querying level and COUNT(*) grouped by level yields the correct breakdown of users per level.', 'Выборка столбца level и COUNT(*) с группировкой по level дает правильное распределение количества пользователей по уровням.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (47, 12, 'Filtering Groups with HAVING', 'Фильтрация групп с помощью HAVING', 1, '<h2>Filtering Grouped Records</h2>
<p>A common mistake is trying to filter grouped results using the <code>WHERE</code> clause. However, <code>WHERE</code> cannot be used with aggregate functions because it filters before grouping occurs.</p>
<h3>The HAVING clause</h3>
<p>To filter groups based on aggregate conditions (e.g. "only show categories with more than 3 courses"), use the <code>HAVING</code> clause. It executes after groups are formed.</p>
<pre><code>SELECT category, COUNT(*) 
FROM courses 
GROUP BY category
HAVING COUNT(*) &gt; 3;
</code></pre>', '<h2>Фильтрация сгруппированных записей</h2>
<p>Распространенной ошибкой является попытка фильтрации сгруппированных результатов с помощью предложения <code>WHERE</code>. Однако <code>WHERE</code> нельзя использовать с агрегатными функциями, поскольку фильтрация происходит до группировки строк.</p>
<h3>Предложение HAVING</h3>
<p>Для фильтрации групп на основе агрегатных условий (например, «показать только категории, содержащие более 3 курсов») используйте предложение <code>HAVING</code>. Оно выполняется после формирования групп.</p>
<pre><code>SELECT category, COUNT(*) 
FROM courses 
GROUP BY category
HAVING COUNT(*) &gt; 3;
</code></pre>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (185, 47, 'What is the key difference between WHERE and HAVING?', 'В чем ключевое различие между WHERE и HAVING?', '["WHERE is faster than HAVING.","WHERE filters rows before grouping; HAVING filters groups after GROUP BY is processed.","HAVING only works on strings.","WHERE only works in SELECT queries."]', '["WHERE выполняется быстрее, чем HAVING.","WHERE фильтрует строки до группировки; HAVING фильтрует группы после выполнения GROUP BY.","HAVING работает только со строками.","WHERE работает только в запросах SELECT."]', 1, 'WHERE filters raw inputs; HAVING filters aggregated groups.', 'WHERE фильтрует исходные входные строки; HAVING фильтрует агрегированные группы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (186, 47, 'Can you use aggregate functions like COUNT() in a WHERE clause?', 'Можно ли использовать агрегатные функции, такие как COUNT(), в предложении WHERE?', '["Yes, always.","No, it throws a syntax error because WHERE runs before aggregates are calculated.","Only in subqueries.","Only if using GROUP BY."]', '["Да, всегда.","Нет, это вызывает синтаксическую ошибку, так как WHERE выполняется до вычисления агрегатов.","Только в подзапросах.","Только при использовании GROUP BY."]', 1, 'WHERE cannot filter on aggregates. You must use HAVING for that.', 'WHERE не может осуществлять фильтрацию по агрегатным значениям. Для этого необходимо использовать HAVING.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (187, 47, 'Which clause ordering is correct in a SQL query?', 'Какой порядок предложений является правильным в SQL-запросе?', '["SELECT -> GROUP BY -> WHERE -> HAVING","SELECT -> WHERE -> GROUP BY -> HAVING","SELECT -> HAVING -> WHERE -> GROUP BY","SELECT -> GROUP BY -> HAVING -> WHERE"]', '["SELECT -> GROUP BY -> WHERE -> HAVING","SELECT -> WHERE -> GROUP BY -> HAVING","SELECT -> HAVING -> WHERE -> GROUP BY","SELECT -> GROUP BY -> HAVING -> WHERE"]', 1, 'The standard clause execution order is SELECT FROM, followed by WHERE filters, then GROUP BY groups, and finally HAVING group filters.', 'Стандартный порядок выполнения предложений: SELECT FROM, за которым следуют фильтры WHERE, затем группировка GROUP BY и, наконец, групповые фильтры HAVING.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (188, 47, 'What does the query: ... GROUP BY level HAVING AVG(xp) > 500 do?', 'Что делает запрос: ... GROUP BY level HAVING AVG(xp) > 500?', '["Finds users with level > 500","Filters out levels where the average XP of users is 500 or less","Deletes users with low XP","Updates user XP scores"]', '["Находит пользователей с уровнем level > 500","Отфильтровывает уровни, в которых средний XP пользователей составляет 500 или меньше","Удаляет пользователей с низким XP","Обновляет оценки XP пользователей"]', 1, 'It groups users by level, calculates the average XP per level, and displays only groups exceeding 500 average XP.', 'Он группирует пользователей по уровню level, вычисляет средний XP на уровень и отображает только те группы, у которых средний XP превышает 500.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (48, 12, 'Aggregation with Joins', 'Агрегация с объединениями (Joins)', 1, '<h2>Combining Joins and Summaries</h2>
<p>Combining joins with aggregate functions lets you compile statistics from multiple related tables. For example, calculating total XP earned by users enrolled in specific courses, or counting completed lessons per course.</p>
<p>To find the number of lessons inside each course:</p>
<pre><code>SELECT courses.title, COUNT(lessons.id) AS total_lessons
FROM courses
LEFT JOIN modules ON courses.id = modules.course_id
LEFT JOIN lessons ON modules.id = lessons.module_id
GROUP BY courses.id;
</code></pre>
<p>Using <code>LEFT JOIN</code> ensures that courses with 0 lessons are still listed with a count of 0, rather than being omitted entirely.</p>', '<h2>Сочетание объединений и итогов</h2>
<p>Объединение JOIN с агрегатными функциями позволяет собирать статистику из нескольких связанных таблиц. Например, вычислять общий XP, заработанный пользователями, записанными на определенные курсы, или подсчитывать количество завершенных уроков по курсу.</p>
<p>Чтобы найти количество уроков в каждом курсе:</p>
<pre><code>SELECT courses.title, COUNT(lessons.id) AS total_lessons
FROM courses
LEFT JOIN modules ON courses.id = modules.course_id
LEFT JOIN lessons ON modules.id = lessons.module_id
GROUP BY courses.id;
</code></pre>
<p>Использование <code>LEFT JOIN</code> гарантирует, что курсы с 0 уроков все равно будут выведены с количеством 0, а не исключены из списка полностью.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (189, 48, 'Why use LEFT JOIN instead of INNER JOIN when counting course lessons?', 'Почему при подсчете уроков курса используется LEFT JOIN вместо INNER JOIN?', '["It runs faster on databases.","To ensure courses with 0 lessons are still displayed in the list with a count of 0.","To hide courses with no lessons.","It is required for aggregates."]', '["Оно выполняется быстрее на базах данных.","Чтобы гарантировать, что курсы с 0 уроков по-прежнему отображаются в списке с количеством 0.","Чтобы скрыть курсы без уроков.","Это обязательно для агрегатов."]', 1, 'Inner joining would omit courses with no lessons. Left join preserves the courses, yielding 0 in the count.', 'Внутреннее объединение исключило бы курсы без уроков. Левое объединение сохраняет курсы, возвращая 0 в подсчете.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (190, 48, 'What does the ''AS'' keyword do in: COUNT(lessons.id) AS total_lessons?', 'Что делает ключевое слово ''AS'' в выражении: COUNT(lessons.id) AS total_lessons?', '["It performs a type coercion.","It aliases/renames the result column in the output table.","It creates a database index.","It declares a variable."]', '["Выполняет приведение типов.","Задает псевдоним/переименовывает результирующий столбец в выходной таблице.","Создает индекс базы данных.","Объявляет переменную."]', 1, 'AS provides a clean alias name for columns in the returned query result table.', 'Ключевое слово AS предоставляет понятный псевдоним (alias) для столбцов в возвращаемой таблице результатов запроса.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (191, 48, 'How do you calculate the total count of completed lessons per user?', 'Как рассчитать общее количество выполненных уроков на одного пользователя?', '["SELECT user_id, COUNT(lesson_id) FROM progress GROUP BY user_id;","SELECT user_id, SUM(lesson_id) FROM progress;","SELECT COUNT(*) FROM progress;","SELECT user_id FROM progress GROUP BY completed_at;"]', '["SELECT user_id, COUNT(lesson_id) FROM progress GROUP BY user_id;","SELECT user_id, SUM(lesson_id) FROM progress;","SELECT COUNT(*) FROM progress;","SELECT user_id FROM progress GROUP BY completed_at;"]', 0, 'Grouping progress rows by user_id and counting the entries returns the totals per user.', 'Группировка строк progress по user_id и подсчет записей возвращает итоговые значения по каждому пользователю.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (192, 48, 'What happens if you run an aggregate join query without a GROUP BY clause?', 'Что произойдет, если запустить агрегатный запрос с объединением без предложения GROUP BY?', '["The query returns all rows normally.","It collapses the entire dataset into a single row, often returning incorrect data for non-aggregated fields.","The database crashes.","It is automatically corrected."]', '["Запрос вернет все строки в обычном режиме.","Он свернет весь набор данных в одну строку, часто возвращая неверные данные для неагрегированных полей.","База данных аварийно завершит работу.","Это автоматически исправляется."]', 1, 'Without GROUP BY, the engine aggregates everything into one single row, throwing off non-aggregated column associations.', 'Без GROUP BY движок сворачивает все данные в одну строку, нарушая ассоциации для неагрегированных столбцов.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (13, 3, 'Module 4: Database Design', 'Модуль 4: Проектирование баз данных', 4);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (49, 13, 'Database Normalization (1NF, 2NF, 3NF)', 'Нормализация баз данных (1NF, 2NF, 3NF)', 1, '<h2>Understanding Database Normalization</h2>
<p>Database Normalization is the process of structuring a relational database to reduce data redundancy and improve data integrity.</p>
<h3>Normal Forms</h3>
<ul>
    <li><strong>1st Normal Form (1NF):</strong> Data is tabular, and each column contains atomic (indivisible) values. No repeating groups or arrays stored in cells.</li>
    <li><strong>2nd Normal Form (2NF):</strong> Must be in 1NF, and all non-key columns must depend entirely on the primary key (no partial dependencies).</li>
    <li><strong>3rd Normal Form (3NF):</strong> Must be in 2NF, and all columns must depend **only** on the primary key, and not on other non-key columns (no transitive dependencies).</li>
</ul>', '<h2>Понимание нормализации баз данных</h2>
<p>Нормализация базы данных — это процесс структурирования реляционной базы данных с целью уменьшения избыточности данных и повышения целостности данных.</p>
<h3>Нормальные формы</h3>
<ul>
    <li><strong>1-я нормальная форма (1NF):</strong> Данные представлены в табличном виде, и каждый столбец содержит атомарные (неделимые) значения. В ячейках не хранятся повторяющиеся группы или массивы.</li>
    <li><strong>2-я нормальная форма (2NF):</strong> Должна находиться в 1NF, и все неключевые столбцы должны полностью зависеть от первичного ключа (отсутствие частичных зависимостей).</li>
    <li><strong>3-я нормальная форма (3NF):</strong> Должна находиться в 2NF, и все столбцы должны зависеть **только** от первичного ключа, а не от других неключевых столбцов (отсутствие транзитивных зависимостей).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (193, 49, 'What is 1st Normal Form (1NF) primarily concerned with?', 'Чем в первую очередь занимается 1-я нормальная форма (1NF)?', '["Removing duplicate database tables","Ensuring cells contain atomic values (no lists/arrays in cells)","Enabling index performance keys","Setting up foreign key links"]', '["Удалением дубликатов таблиц базы данных","Обеспечением того, чтобы ячейки содержали атомарные значения (без списков/массивов в ячейках)","Включением ключей производительности индексов","Настройкой связей по внешним ключам"]', 1, '1NF requires that table attributes contain only single, indivisible values.', '1NF требует, чтобы атрибуты таблицы содержали только единичные, неделимые значения.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (194, 49, 'What is a transitive dependency in database design?', 'Что такое транзитивная зависимость в проектировании баз данных?', '["A relationship between two host databases","A non-key column depending on another non-key column instead of the primary key","A foreign key pointing to itself","A temporary table lock"]', '["Связь между двумя хост-базами данных","Зависимость неключевого столбца от другого неключевого столбца вместо первичного ключа","Внешний ключ, указывающий на самого себя","Временная блокировка таблицы"]', 1, 'Transitive dependency means Column C depends on Column B, which depends on Primary Key A. 3NF resolves this by splitting them into separate tables.', 'Транзитивная зависимость означает, что столбец C зависит от столбца B, который зависит от первичного ключа A. 3NF устраняет это путем разделения их на отдельные таблицы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (195, 49, 'What is a main benefit of normalising a database?', 'В чем основное преимущество нормализации базы данных?', '["Faster read queries on unindexed columns","Reduced data redundancy and prevention of update anomalies","Fewer tables to write queries for","Lower storage space requirements for index arrays"]', '["Более быстрое чтение запросов по неиндексированным столбцам","Снижение избыточности данных и предотвращение аномалий при обновлении","Меньше таблиц для написания запросов","Меньшие требования к объему хранилища для массивов индексов"]', 1, 'Normalization removes duplicate entries, ensuring that changes only need updating in one location.', 'Нормализация устраняет дубликаты записей, гарантируя, что изменения нужно будет вносить только в одном месте.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (196, 49, 'If a student''s address details are repeated on every enrollment record, which normal form is violated?', 'Если адресные данные студента повторяются в каждой записи о зачислении, какая нормальная форма нарушается?', '["1NF","2NF","3NF","None, this is correct design."]', '["1NF","2NF","3NF","Никакая, это правильная структура."]', 1, 'Address details depend on the student, not the enrollment record key itself. This is a partial dependency, violating 2NF (and 3NF).', 'Адресные данные зависят от студента, а не от ключа самой записи о зачислении. Это частичная зависимость, нарушающая 2NF (и 3NF).');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (50, 13, 'Foreign Keys & Integrity Constraints', 'Внешние ключи и ограничения целостности', 1, '<h2>Enforcing Data Integrity</h2>
<p>To keep database relationships accurate, databases use constraints. Constraints are rules enforced on data columns to prevent garbage data.</p>
<h3>Foreign Keys</h3>
<p>A foreign key is a column that points to the primary key of another table. It ensures **referential integrity**, meaning you cannot add a lesson with a <code>module_id</code> that doesn''t exist.</p>
<h3>Integrity Rules</h3>
<ul>
    <li><code>ON DELETE CASCADE</code>: If a module is deleted, all its associated lessons are deleted automatically.</li>
    <li><code>ON DELETE SET NULL</code>: If a user is deleted, keep their notes but set the <code>user_id</code> to NULL.</li>
    <li><code>NOT NULL</code>: Enforces that a column must have a value.</li>
    <li><code>UNIQUE</code>: Ensures all values in a column are distinct (e.g. <code>email</code>).</li>
</ul>', '<h2>Обеспечение целостности данных</h2>
<p>Чтобы поддерживать связи в базе данных в корректном состоянии, используются ограничения (constraints). Ограничения — это правила, применяемые к столбцам данных для предотвращения ввода некорректных значений.</p>
<h3>Внешние ключи</h3>
<p>Внешний ключ (foreign key) — это столбец, указывающий на первичный ключ другой таблицы. Он обеспечивает **ссылочную целостность** (referential integrity), гарантируя, что вы не сможете добавить урок с несуществующим <code>module_id</code>.</p>
<h3>Правила целостности</h3>
<ul>
    <li><code>ON DELETE CASCADE</code>: При удалении модуля все связанные с ним уроки удаляются автоматически.</li>
    <li><code>ON DELETE SET NULL</code>: При удалении пользователя его заметки сохраняются, но полю <code>user_id</code> присваивается значение NULL.</li>
    <li><code>NOT NULL</code>: Требует обязательного наличия значения в столбце.</li>
    <li><code>UNIQUE</code>: Гарантирует, что все значения в столбце уникальны (например, <code>email</code>).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (197, 50, 'What does referential integrity mean?', 'Что означает ссылочная целостность?', '["Queries run faster.","Every foreign key value must match an existing primary key value in the referenced table.","Tables are encrypted.","Users are logged out on token expiration."]', '["Запросы выполняются быстрее.","Каждое значение внешнего ключа должно соответствовать существующему значению первичного ключа в связанной таблице.","Таблицы зашифрованы.","Пользователи выходят из системы при истечении срока действия токена."]', 1, 'Referential integrity prevents broken links by ensuring foreign keys point to actual records.', 'Ссылочная целостность предотвращает появление разорванных связей, гарантируя, что внешние ключи указывают на реально существующие записи.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (198, 50, 'What happens if a parent record is deleted when ON DELETE CASCADE is configured?', 'Что происходит при удалении родительской записи, если настроено правило ON DELETE CASCADE?', '["The deletion is blocked.","All child records referencing the parent are deleted automatically.","The foreign key columns are set to NULL.","A warning is logged but nothing changes."]', '["Удаление блокируется.","Все дочерние записи, ссылающиеся на родительскую, удаляются автоматически.","Столбцам внешнего ключа присваивается значение NULL.","Записывается предупреждение, но ничего не меняется."]', 1, 'CASCADE propagates deletions down to child records automatically.', 'CASCADE автоматически распространяет операцию удаления вниз на все связанные дочерние записи.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (199, 50, 'Which constraint ensures that a column cannot store blank/empty rows?', 'Какое ограничение гарантирует, что столбец не может содержать пустые записи (NULL)?', '["PRIMARY KEY","NOT NULL","UNIQUE","CHECK"]', '["PRIMARY KEY","NOT NULL","UNIQUE","CHECK"]', 1, 'NOT NULL prevents columns from accepting NULL records.', 'Ограничение NOT NULL не позволяет столбцам принимать значения NULL.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (200, 50, 'What is the purpose of a UNIQUE constraint?', 'Какова цель ограничения UNIQUE?', '["It makes the column the primary key.","It ensures that no duplicate values are allowed in the column.","It limits the column data type to strings.","It creates a temporary index table."]', '["Оно делает столбец первичным ключом.","Оно гарантирует, что в столбце не допускаются дублирующиеся значения.","Оно ограничивает тип данных столбца строками.","Оно создает временную таблицу индексов."]', 1, 'UNIQUE ensures that all values in the column are distinct (e.g. no two users can register with the same email).', 'UNIQUE гарантирует уникальность всех значений в столбце (например, чтобы два пользователя не могли зарегистрироваться на одну и ту же электронную почту).');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (51, 13, 'Indexes & Query Optimization', 'Индексы и оптимизация запросов', 1, '<h2>Query Optimization & Indexing</h2>
<p>As databases grow to millions of rows, searching through tables sequentially (table scan) becomes extremely slow. To speed up reads, databases use Indexes.</p>
<h3>Database Indexes</h3>
<p>An index is a data structure (usually a B-Tree) that the database engine uses to locate rows quickly without scanning the whole table. Think of it like the index of a book.</p>
<pre><code>CREATE INDEX idx_user_email ON users(email);</code></pre>
<h3>Trade-offs</h3>
<p>While indexes speed up **read queries** (<code>SELECT</code>), they slow down **write queries** (<code>INSERT</code>, <code>UPDATE</code>, <code>DELETE</code>) because the database must update the index structure every time the data changes. Use them selectively.</p>', '<h2>Оптимизация запросов и индексирование</h2>
<p>По мере роста баз данных до миллионов строк последовательный поиск по таблицам (сканирование таблицы) становится крайне медленным. Для ускорения чтения базы данных используют индексы.</p>
<h3>Индексы базы данных</h3>
<p>Индекс — это структура данных (обычно B-дерево), которую СУБД использует для быстрого поиска строк без сканирования всей таблицы. Это похоже на алфавитный указатель в конце книги.</p>
<pre><code>CREATE INDEX idx_user_email ON users(email);</code></pre>
<h3>Компромиссы</h3>
<p>В то время как индексы ускоряют **запросы чтения** (<code>SELECT</code>), они замедляют **запросы записи** (<code>INSERT</code>, <code>UPDATE</code>, <code>DELETE</code>), поскольку база данных должна обновлять структуру индекса при каждом изменении данных. Используйте их выборочно.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (201, 51, 'What is a primary benefit of creating an index on a column?', 'Каково основное преимущество создания индекса для столбца?', '["Faster insert operations","Significantly faster read queries (SELECT) on that column","Smaller database file size","Automatic data normalization"]', '["Более быстрые операции вставки","Значительно более быстрое выполнение запросов чтения (SELECT) по этому столбцу","Меньший размер файла базы данных","Автоматическая нормализация данных"]', 1, 'Indexes provide lookup pointers, reducing table scan requirements and improving query speeds.', 'Индексы предоставляют указатели для быстрого поиска, уменьшая потребность в сканировании всей таблицы и увеличивая скорость выполнения запросов.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (202, 51, 'What is a trade-off of having too many indexes in a table?', 'Каковы издержки наличия слишком большого количества индексов в таблице?', '["Reads become slower.","Writes (INSERT, UPDATE, DELETE) become slower because index tables must also be updated.","The schema gets corrupted.","It blocks database connections."]', '["Чтение становится медленнее.","Запись (INSERT, UPDATE, DELETE) становится медленнее, так как таблицы индексов тоже должны обновляться.","Схема данных повреждается.","Это блокирует подключения к базе данных."]', 1, 'Every write requires index rebuilding, which consumes processing time.', 'Каждая запись требует перестроения соответствующего индекса, что расходует процессорное время.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (203, 51, 'Which column type is indexed automatically by default in relational databases?', 'Какой тип столбца индексируется автоматически по умолчанию в реляционных базах данных?', '["NOT NULL columns","Primary Keys","Foreign Keys","Text columns"]', '["Столбцы NOT NULL","Первичные ключи (Primary Keys)","Внешние ключи (Foreign Keys)","Текстовые столбцы"]', 1, 'Primary keys are auto-indexed to ensure uniqueness and fast lookup speeds.', 'Первичные ключи индексируются автоматически для обеспечения уникальности и высокой скорости поиска.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (204, 51, 'Which operation performs a sequential check of every row in a table?', 'Какая операция выполняет последовательную проверку каждой строки в таблице?', '["Index scan","Table scan (Full Table Scan)","Join query","B-Tree traversal"]', '["Индексное сканирование (Index scan)","Сканирование всей таблицы (Full Table Scan)","Соединительный запрос (Join)","Обход B-дерева"]', 1, 'A full table scan searches every row, which is inefficient for large databases.', 'Полное сканирование таблицы осуществляет поиск по всем строкам подряд, что крайне неэффективно для больших баз данных.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (52, 13, 'Database Migrations & Schemas', 'Миграции и схемы баз данных', 1, '<h2>Managing Database Evolution</h2>
<p>As applications evolve, their database structure changes. Database Migrations are version-controlled files that track changes to the database schema over time.</p>
<h3>Why Migrations?</h3>
<p>Instead of manually running SQL scripts, migrations let the team apply schema updates (e.g. adding a new table or column) consistently across development, staging, and production environments.</p>
<h3>Up and Down migrations</h3>
<ul>
    <li><strong>Up:</strong> Describes the changes to apply (e.g. <code>ALTER TABLE ADD COLUMN</code>).</li>
    <li><strong>Down:</strong> Describes how to undo those changes (e.g. <code>ALTER TABLE DROP COLUMN</code>).</li>
</ul>', '<h2>Управление эволюцией баз данных</h2>
<p>По мере развития приложений меняется и структура их баз данных. Миграции баз данных — это файлы под управлением системы контроля версий, которые фиксируют изменения схемы базы данных во времени.</p>
<h3>Зачем нужны миграции?</h3>
<p>Вместо ручного запуска SQL-скриптов миграции позволяют команде согласованно применять обновления схемы (например, добавление новой таблицы или столбца) в средах разработки, тестирования и промышленной эксплуатации.</p>
<h3>Прямые (Up) и обратные (Down) миграции</h3>
<ul>
    <li><strong>Up (Вверх):</strong> Описывает применяемые изменения схемы (например, <code>ALTER TABLE ADD COLUMN</code>).</li>
    <li><strong>Down (Вниз):</strong> Описывает, как отменить эти изменения (например, <code>ALTER TABLE DROP COLUMN</code>).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (205, 52, 'What is a database migration?', 'Что такое миграция базы данных?', '["Moving a database from one server to another physically","Version-controlled files that modify and track database schemas over time","Backing up table data","Compressing database logs"]', '["Физический перенос базы данных с одного сервера на другой","Находящиеся под контролем версий файлы, которые изменяют и отслеживают схемы баз данных со временем","Резервное копирование данных таблиц","Сжатие логов базы данных"]', 1, 'Migrations track alterations to the DB schema in source control, keeping teams aligned.', 'Миграции фиксируют изменения структуры БД в системе контроля версий, синхронизируя работу команды.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (206, 52, 'What is the purpose of a ''down'' migration script?', 'Какова цель скрипта обратной миграции ''down''?', '["To delete the production database","To revert/rollback the schema changes applied by the corresponding ''up'' script","To optimize indices","To import test seed data"]', '["Удалить рабочую базу данных","Откатить/отменить изменения схемы, примененные соответствующим скриптом ''up''","Оптимизировать индексы","Импортировать тестовые посевные данные (seed)"]', 1, 'Down scripts undo schema modifications, returning the DB to its previous state.', 'Скрипты down отменяют структурные изменения схемы, возвращая базу данных в ее предыдущее состояние.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (207, 52, 'Which SQL command is used to add a new column to an existing table?', 'Какая команда SQL используется для добавления нового столбца в существующую таблицу?', '["UPDATE TABLE","ALTER TABLE","CHANGE SCHEMA","ADD COLUMN TO"]', '["UPDATE TABLE","ALTER TABLE","CHANGE SCHEMA","ADD COLUMN TO"]', 1, 'ALTER TABLE modifies the structure of an existing table.', 'ALTER TABLE изменяет структуру существующей таблицы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (208, 52, 'Why is seeding different from migrating?', 'Почему наполнение БД (seeding) отличается от миграции (migrating)?', '["Migrating updates structure (schema); seeding imports sample/mock data.","Seeding is done by developers; migrating by administrators.","Migrating is only for SQLite; seeding is for SQL Server.","There is no difference."]', '["Миграция обновляет структуру (схему); наполнение импортирует демонстрационные/тестовые данные.","Наполнение выполняется разработчиками; миграция — администраторами.","Миграция предназначена только для SQLite; наполнение — для SQL Server.","Разницы нет."]', 0, 'Migrations build the architecture (tables/keys); seeding fills the database with initial records.', 'Миграции строят архитектуру (таблицы/ключи); наполнение (seeding) заполняет базу данных начальными записями.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (14, 4, 'Module 1: Audience Analysis', 'Модуль 1: Анализ аудитории', 1);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (53, 14, 'Identifying Target Audiences', 'Определение целевой аудитории', 1, '<h2>Analyzing the Reader</h2>
<p>Technical writing is writing with a purpose, targeted at a specific reader. The first step in any writing project is understanding your audience.</p>
<h3>Audience Categories</h3>
<ul>
    <li><strong>End-Users:</strong> Require simple, task-oriented guides with minimal jargon (e.g. product manuals).</li>
    <li><strong>Developers/Engineers:</strong> Require precise specs, code blocks, API references, and conceptual architectures.</li>
    <li><strong>Managers/Executives:</strong> Require high-level summaries, value propositions, and operational impacts.</li>
</ul>
<p>Failing to identify the target audience results in documents that are either too simple to be useful or too complex to understand.</p>', '<h2>Анализ читателя</h2>
<p>Техническое описание (техническое письмо) — это создание текстов с конкретной целью, ориентированных на определенного читателя. Первым шагом в любом проекте по написанию текстов является понимание вашей аудитории.</p>
<h3>Категории аудитории</h3>
<ul>
    <li><strong>Конечные пользователи:</strong> Требуют простых, ориентированных на задачи руководств с минимальным использованием профессионального сленга (например, руководства по эксплуатации).</li>
    <li><strong>Разработчики/инженеры:</strong> Требуют точных спецификаций, блоков кода, справочников API и концептуальных схем архитектуры.</li>
    <li><strong>Менеджеры/руководители:</strong> Требуют резюме высокого уровня (executive summaries), ценностных предложений и оценки операционного воздействия.</li>
</ul>
<p>Неспособность правильно определить целевую аудиторию приводит к созданию документов, которые либо слишком просты, чтобы быть полезными, либо слишком сложны для понимания.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (209, 53, 'What is the first step in any technical writing project?', 'Каков первый шаг в любом проекте технического описания?', '["Writing the code examples","Identifying and analyzing the target audience","Designing the layout theme","Choosing a publishing tool"]', '["Написание примеров кода","Определение и анализ целевой аудитории","Разработка темы макета","Выбор инструмента публикации"]', 1, 'You must know who you are writing for to select the appropriate tone, structure, and complexity.', 'Вы должны знать, для кого пишете, чтобы выбрать соответствующий тон, структуру и уровень сложности.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (210, 53, 'Which group requires highly detailed API specs and code examples?', 'Какая группа требует высокодетализированных спецификаций API и примеров кода?', '["Executive managers","End-users","Software Developers / Engineers","General public"]', '["Руководители высшего звена","Конечные пользователи","Разработчики ПО / инженеры","Широкая публика"]', 2, 'Developers need code blocks, parameters, and precise types to implement integrations.', 'Разработчикам требуются блоки кода, параметры и точные типы данных для реализации интеграций.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (211, 53, 'What happens if you write documentation for end-users using heavy technical jargon?', 'Что произойдет, если вы напишете документацию для конечных пользователей с использованием сложного технического жаргона?', '["They appreciate the professionalism.","They will struggle to understand and fail to complete tasks.","It improves SEO ranking.","It saves printing costs."]', '["Они оценят профессионализм.","Им будет трудно ее понять, и они не смогут выполнить задачи.","Это улучшит поисковое ранжирование (SEO).","Это сэкономит затраты на печать."]', 1, 'Excessive jargon creates cognitive barriers for non-technical users trying to accomplish basic goals.', 'Чрезмерный технический жаргон создает когнитивные барьеры для нетехнических пользователей, пытающихся достичь базовых целей.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (212, 53, 'Which documentation is usually targeted at managers?', 'Какая документация обычно ориентирована на менеджеров?', '["API reference guides","High-level executive summaries and implementation case studies","Command-line cheat sheets","Troubleshooting source codes"]', '["Справочные руководства по API","Краткие резюме высокого уровня (executive summaries) и примеры внедрения (case studies)","Шпаргалки по командной строке","Исходный код для устранения неполадок"]', 1, 'Managers need to understand business value, integration effort, and outcomes, not code syntax.', 'Менеджерам необходимо понимать бизнес-ценность, трудозатраты на интеграцию и результаты, а не синтаксис кода.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (54, 14, 'Adjusting Tone & Vocabulary', 'Настройка тона и словарного запаса', 1, '<h2>Choosing the Right Words</h2>
<p>Once you know your audience, you must adjust your vocabulary, tone, and sentence complexity accordingly.</p>
<h3>Tone Guidelines</h3>
<p>Technical documentation should be:</p>
<ul>
    <li><strong>Objective:</strong> Focus on facts, avoid marketing hype or emotional language.</li>
    <li><strong>Helpful:</strong> Maintain a constructive, guide-oriented tone.</li>
    <li><strong>Direct:</strong> Use straightforward grammar structures.</li>
</ul>
<h3>Managing Jargon</h3>
<p>Jargon represents specialized terminology. If you must use a technical term with a non-expert audience, define it on first use or link to a glossary.</p>', '<h2>Выбор правильных слов</h2>
<p>Как только вы узнали свою аудиторию, вы должны скорректировать свой словарный запас, тон и сложность предложений соответствующим образом.</p>
<h3>Рекомендации по тону</h3>
<p>Техническая документация должна быть:</p>
<ul>
    <li><strong>Объективной:</strong> Сосредоточьтесь на фактах, избегайте маркетинговой шумихи или эмоционального языка.</li>
    <li><strong>Полезной:</strong> Поддерживайте конструктивный, ориентированный на помощь тон.</li>
    <li><strong>Прямой:</strong> Используйте простые и понятные грамматические структуры.</li>
</ul>
<h3>Работа с терминологией (жаргоном)</h3>
<p>Профессиональный сленг или термины представляют собой специализированную лексику. Если вы вынуждены использовать технический термин перед неэкспертной аудиторией, дайте ему определение при первом упоминании или дайте ссылку на глоссарий.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (213, 54, 'Which tone is most appropriate for technical documentation?', 'Какой тон наиболее уместен для технической документации?', '["Enthusiastic and promotional","Objective, direct, and helpful","Casual and humorous","Formal and dense"]', '["Восторженный и рекламный","Объективный, прямой и полезный","Неформальный и юмористический","Официальный и перегруженный"]', 1, 'Documentation should be clear and unbiased, helping the reader solve problems without distraction.', 'Документация должна быть четкой и непредвзятой, помогая читателю решать проблемы, не отвлекаясь на лишнее.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (214, 54, 'What is ''jargon''?', 'Что такое «жаргон» (профессиональный сленг)?', '["Grammar errors","Specialized terms used by a specific group that others may not understand","File extensions","A type of code formatting"]', '["Грамматические ошибки","Специализированные термины, используемые конкретной группой, которые другие могут не понять","Расширения файлов","Тип форматирования кода"]', 1, 'Jargon is domain-specific vocabulary. While helpful to experts, it confuses laypeople.', 'Профессиональный сленг — это лексика, специфичная для конкретной предметной области. Будучи полезной для экспертов, она запутывает непосвященных людей.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (215, 54, 'What should you do if you must introduce a complex term to beginners?', 'Что делать, если вы вынуждены представить сложный термин новичкам?', '["Ignore it and use simpler words.","Define the term on first use, or link to a glossary.","Assume they will look it up themselves.","Put it in bold without explanations."]', '["Игнорировать его и использовать более простые слова.","Определить термин при первом использовании или дать ссылку на глоссарий.","Предположить, что они найдут его значение сами.","Выделить его жирным шрифтом без объяснений."]', 1, 'Defining the term immediately keeps the reader engaged and builds their knowledge.', 'Немедленное определение термина удерживает внимание читателя и расширяет его знания.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (216, 54, 'Why should documentation avoid emotional or marketing language?', 'Почему в документации следует избегать эмоционального или маркетингового языка?', '["It takes up too much memory.","It degrades objectivity and wastes the reader''s time.","It is blocked by compilers.","It slows down translation."]', '["Это занимает слишком много памяти.","Это снижает объективность и тратит время читателя.","Это блокируется компиляторами.","Это замедляет перевод."]', 1, 'Readers consult docs to find solutions quickly, not to read marketing copy.', 'Читатели обращаются к документации, чтобы быстро найти решения задач, а не читать рекламные тексты.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (55, 14, 'User Documentation Personas', 'Персонажи пользовательской документации', 1, '<h2>Applying Personas in Technical Writing</h2>
<p>Just like UX designers, technical writers use reader personas to guide content decisions.</p>
<h3>Drafting a Writer''s Persona</h3>
<p>A documentation persona focuses on:
<ul>
    <li><strong>Technical literacy:</strong> How comfortable are they with technologies related to the topic?</li>
    <li><strong>Context of use:</strong> Are they reading this in a rush during a server crash, or studying it slowly for onboarding?</li>
    <li><strong>Goal:</strong> What specific task are they trying to complete?</li>
</ul>
<p>Designing documentation with these factors in mind ensures layout formats (e.g. quick-start references vs detailed manuals) fit the reader''s situation.</p>', '<h2>Применение персонажей в техническом описании</h2>
<p>Как и UX-дизайнеры, технические писатели используют персонажей (образы читателей) для принятия решений по содержанию.</p>
<h3>Составление персонажа читателя</h3>
<p>Персонаж документации фокусируется на:
<ul>
    <li><strong>Технической грамотности:</strong> Насколько уверенно они чувствуют себя с технологиями, связанными с темой?</li>
    <li><strong>Контексте использования:</strong> Читают ли они это в спешке во время сбоя сервера или вдумчиво изучают в процессе адаптации (onboarding)?</li>
    <li><strong>Цели:</strong> Какую конкретно задачу они пытаются решить?</li>
</ul>
<p>Проектирование документации с учетом этих факторов гарантирует, что форматы макета (например, краткие справочники по быстрому запуску или подробные руководства) соответствуют ситуации читателя.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (217, 55, 'What does a documentation reader persona focus on?', 'На чем фокусируется персонаж читателя документации?', '["The user''s shopping habits","The reader''s technical background, context, and immediate goals","The user''s social media activity","The reader''s company revenue"]', '["Покупательские привычки пользователя","Техническая подготовка читателя, его контекст и непосредственные цели","Активность пользователя в социальных сетях","Доход компании читателя"]', 1, 'Personas help writers visualize the reader''s environment, knowledge level, and needs.', 'Персонажи помогают авторам визуализировать окружение читателя, уровень его знаний и потребностей.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (218, 55, 'If a developer reads docs during a server outage (context of use), what format do they need?', 'Если разработчик читает документацию во время сбоя сервера (контекст использования), какой формат ему нужен?', '["A long historical introduction","A clear, scannable troubleshooting guide or quick-reference commands","A promotional video","An academic thesis paper"]', '["Длинное историческое введение","Четкое, легко читаемое руководство по устранению неполадок или команды быстрого вызова","Промо-видео","Академическая диссертация"]', 1, 'Urgent situations demand immediate answers, bullet lists, and copy-pasteable recovery codes.', 'Критические ситуации требуют немедленных ответов, маркированных списков и готовых к копированию кодов восстановления.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (219, 55, 'How does ''technical literacy'' affect writing?', 'Как «техническая грамотность» влияет на написание текстов?', '["It determines the spelling rules.","It dictates the appropriate complexity of concepts and level of explanation needed.","It affects the page load times.","It changes the font styling."]', '["Она определяет правила орфографии.","Она диктует соответствующую сложность понятий и необходимый уровень объяснений.","Она влияет на время загрузки страницы.","Она меняет стили шрифтов."]', 1, 'Low literacy requires step-by-step guidance, while high literacy users prefer concise parameters.', 'Низкая грамотность требует пошаговых инструкций, в то время как пользователи с высокой грамотностью предпочитают краткие параметры.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (220, 55, 'Should a reader persona represent a real individual?', 'Должен ли персонаж читателя представлять реального человека?', '["Yes, a specific client.","No, it is a synthesized archetype representing a broader audience profile.","Yes, the lead programmer.","No, it represents the brand mascot."]', '["Да, конкретного клиента.","Нет, это собирательный архетип, представляющий более широкий профиль аудитории.","Да, ведущего программиста.","Нет, он представляет талисман бренда."]', 1, 'Like design personas, writing personas aggregate characteristics of common audience types.', 'Как и персонажи в дизайне, персонажи в техническом описании объединяют характеристики типичных представителей аудитории.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (56, 14, 'Assessing Pre-requisite Knowledge', 'Оценка предварительных знаний', 1, '<h2>Mapping Pre-requisites</h2>
<p>To avoid confusing or boring readers, you must define what knowledge is assumed. This is called assessing pre-requisite knowledge.</p>
<h3>Prerequisites section</h3>
<p>It is best practice to list assumptions at the very top of complex guides. For example:
<pre><code><strong>Prerequisites:</strong> Before starting this guide, you should have basic familiarity with HTML and CSS.</code></pre>
This sets expectations, saving time for readers who are not ready, and directing them to introductory resources first.</p>', '<h2>Определение предварительных требований</h2>
<p>Чтобы избежать путаницы или скуки у читателей, вы должны определить, какие базовые знания предполагаются. Это называется оценкой предварительных требований.</p>
<h3>Раздел предварительных требований</h3>
<p>Рекомендуется перечислять предположения в самом верху сложных руководств. Например:
<pre><code><strong>Prerequisites:</strong> Before starting this guide, you should have basic familiarity with HTML and CSS.</code></pre>
Это формирует правильные ожидания, экономя время неподготовленных читателей и направляя их сначала к вводным ресурсам.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (221, 56, 'Where should pre-requisite knowledge assumptions be documented?', 'Где следует документировать предположения о предварительных знаниях?', '["At the very end of the guide","At the top of the document or guide","In the database schema","Only in the project contract"]', '["В самом конце руководства","В верхней части документа или руководства","В схеме базы данных","Только в контракте проекта"]', 1, 'Listing prerequisites first prevents readers from wasting time on concepts they aren''t prepared to implement.', 'Указание предварительных требований в самом начале предотвращает трату времени читателей на концепции, к реализации которых они еще не готовы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (222, 56, 'What is the purpose of listing pre-requisites?', 'Какова цель перечисления предварительных требований?', '["To discourage new readers from learning","To set clear expectations and link to introductory material if needed","To rank higher on search indexes","To increase the word count"]', '["Чтобы отбить охоту учиться у новых читателей","Чтобы установить четкие ожидания и при необходимости дать ссылки на вводный материал","Чтобы занять более высокие позиции в поисковых индексах","Чтобы увеличить количество слов"]', 1, 'Prerequisites prepare the reader, ensuring they possess the core concepts required to succeed.', 'Предварительные требования подготавливают читателя, гарантируя, что он владеет базовыми понятиями, необходимыми для успеха.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (223, 56, 'If your guide covers ''React components'', which of the following is a logical pre-requisite?', 'Если ваше руководство посвящено компонентам React (React components), что из следующего является логичным предварительным требованием?', '["Advanced database sharding","Basic JavaScript and DOM concepts","Server security certificates","Technical writing grammar rules"]', '["Продвинутое шардирование баз данных","Базовые концепции JavaScript и DOM","Сертификаты безопасности сервера","Правила грамматики технического письма"]', 1, 'React is built on JavaScript, making a foundation in JS necessary before understanding React structures.', 'React построен на базе JavaScript, поэтому знание основ JS необходимо перед изучением структур React.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (224, 56, 'How should you handle readers who lack the prerequisites?', 'Как следует поступать с читателями, которым не хватает предварительных знаний?', '["Tell them they cannot read further.","Provide links to foundational guides or tutorials.","Ignore them entirely.","Write the guide in multiple levels of complexity at once."]', '["Сказать им, что они не могут читать дальше.","Предоставить ссылки на базовые руководства или учебные пособия.","Полностью игнорировать их.","Писать руководство сразу на нескольких уровнях сложности."]', 1, 'Linking to intro courses keeps documentation accessible, offering learning paths to beginners.', 'Ссылки на вводные курсы делают документацию доступной, предлагая пути обучения для новичков.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (15, 4, 'Module 2: Structuring Docs', 'Модуль 2: Структурирование документов', 2);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (57, 15, 'Creating Document Outlines', 'Создание планов документов', 1, '<h2>Drafting Document Outlines</h2>
<p>Outlining is the roadmap of your writing. It structures your thoughts and ensures logical flow before you write full paragraphs.</p>
<h3>Outline Structure</h3>
<p>A good outline organizes content hierarchically. Use a logical order:
<ol>
    <li>Introduction / Goal of the document.</li>
    <li>Prerequisites / Setup steps.</li>
    <li>Core instructions (step-by-step).</li>
    <li>Troubleshooting common issues.</li>
    <li>Summary / Next steps.</li>
</ol></p>', '<h2>Составление планов документов</h2>
<p>Составление плана — это дорожная карта вашего текста. Оно структурирует ваши мысли и обеспечивает логическую последовательность до того, как вы начнете писать полные абзацы.</p>
<h3>Структура плана</h3>
<p>Хороший план организует контент иерархически. Используйте логический порядок:
<ol>
    <li>Введение / Цель документа.</li>
    <li>Предварительные требования / Шаги по настройке.</li>
    <li>Основные инструкции (пошаговые).</li>
    <li>Устранение распространенных неполадок.</li>
    <li>Резюме / Следующие шаги.</li>
</ol></p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (225, 57, 'Why is creating an outline valuable before writing?', 'Почему создание плана ценно перед написанием текста?', '["It formats CSS styles.","It helps organize thoughts, ensures logical flow, and saves time during drafting.","It generates automated code tests.","It is required for PDF publication."]', '["Это форматирует стили CSS.","Это помогает упорядочить мысли, обеспечивает логическое изложение и экономит время при написании черновика.","Это генерирует автоматические тесты кода.","Это требуется для публикации в формате PDF."]', 1, 'Outlining builds the document skeleton, ensuring a logical flow before details are fleshed out.', 'Составление плана создает «скелет» документа, обеспечивая логическую последовательность изложения до того, как будут прописаны детали.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (226, 57, 'Which section typically follows the introduction in technical guides?', 'Какой раздел обычно следует за введением в технических руководствах?', '["The index glossary","Setup / Prerequisites","Troubleshooting tips","The writer credits"]', '["Алфавитный указатель / глоссарий","Настройка / Предварительные требования","Советы по устранению неполадок","Благодарности авторам"]', 1, 'Before executing tasks, readers must set up their environment or verify pre-requisites.', 'Перед выполнением задач читатели должны настроить свою среду или проверить предварительные требования.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (227, 57, 'What does outline hierarchy represent?', 'Что представляет собой иерархия плана?', '["The cost of creating sections","The logical nesting of ideas from general topics to specific details","The file path layout","The font sizes in CSS"]', '["Стоимость создания разделов","Логическую вложенность идей от общих тем к конкретным деталям","Структуру путей к файлам","Размеры шрифтов в CSS"]', 1, 'Hierarchy groups related subtopics under main headers, guiding the reading path.', 'Иерархия группирует связанные подтемы под основными заголовками, направляя путь чтения.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (228, 57, 'If a guide contains 3 distinct tasks, how should the outline handle them?', 'Если руководство содержит 3 отдельные задачи, как план должен описывать их?', '["Combine all steps into one giant list","Create separate nested headers for each task","Put them in the introduction","Mention only the first task"]', '["Объединить все шаги в один гигантский список","Создать отдельные вложенные заголовки для каждой задачи","Поместить их во введение","Упомянуть только первую задачу"]', 1, 'Nesting tasks under distinct headings makes the document modular and searchable.', 'Размещение задач под отдельными заголовками делает документ модульным и удобным для поиска.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (58, 15, 'Design Layout & Scannability', 'Макет дизайна и удобочитаемость (сканируемость)', 1, '<h2>Writing for Scannability</h2>
<p>Online readers rarely read every word. Instead, they scan pages to find the specific info they need. Your layout must support this scanning behavior.</p>
<h3>Techniques for Scannability</h3>
<ul>
    <li><strong>Use clear headings:</strong> Headings act as visual landmarks.</li>
    <li><strong>Keep paragraphs short:</strong> Limit paragraphs to 3-4 sentences. Huge blocks of text repel readers.</li>
    <li><strong>Utilize lists:</strong> Bullet or numbered lists break down dense ideas.</li>
    <li><strong>Use visual cues:</strong> Bold key terms, put code in inline blocks, and place critical warnings in callouts.</li>
</ul>', '<h2>Пишем для быстрого сканирования глазами</h2>
<p>Онлайн-читатели редко вчитываются в каждое слово. Вместо этого они бегло просматривают («сканируют») страницы, чтобы найти нужную информацию. Ваш макет должен поддерживать такое поведение при чтении.</p>
<h3>Методы повышения удобочитаемости</h3>
<ul>
    <li><strong>Используйте четкие заголовки:</strong> Заголовки служат визуальными ориентирами.</li>
    <li><strong>Делайте абзацы короткими:</strong> Ограничивайте абзацы 3-4 предложениями. Огромные блоки текста отпугивают читателей.</li>
    <li><strong>Используйте списки:</strong> Маркированные или нумерованные списки разбивают сложные идеи на части.</li>
    <li><strong>Используйте визуальные подсказки:</strong> Выделяйте ключевые термины жирным шрифтом, помещайте код во встроенные блоки и размещайте важные предупреждения во врезках (callouts).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (229, 58, 'How do online readers interact with documentation?', 'Как онлайн-читатели взаимодействуют с документацией?', '["They read word-for-word from start to finish.","They scan the page looking for headings, lists, and bold text.","They only read the summaries.","They copy-paste the entire page into translation tools."]', '["Они читают слово в слово от начала до конца.","Они сканируют страницу в поисках заголовков, списков и жирного текста.","Они читают только краткие резюме.","Они копируют и вставляют всю страницу в инструменты перевода."]', 1, 'Scanning is the dominant reading pattern on screens; layouts must assist fast searching.', 'Беглый просмотр — это доминирующий паттерн чтения на экранах; макеты должны помогать быстрому поиску.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (230, 58, 'Which formatting choice makes a list of steps easiest to follow?', 'Какой вариант форматирования делает список шагов наиболее простым для выполнения?', '["A long single paragraph","A bulleted list","A numbered list","A table matrix"]', '["Длинный одиночный абзац","Маркированный список","Нумерованный список","Табличная матрица"]', 2, 'Numbered lists imply sequence and order, which is ideal for step-by-step procedures.', 'Нумерованные списки предполагают последовательность и порядок, что идеально подходит для пошаговых процедур.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (231, 58, 'What is a major risk of using massive, multi-sentence paragraphs in documentation?', 'Каков основной риск использования массивных абзацев из множества предложений в документации?', '["They load slower.","They create a ''wall of text'' that readers ignore or struggle to digest.","They break code block styles.","They violate search terms."]', '["Они загружаются медленнее.","Они создают «стену текста», которую читатели игнорируют или с трудом усваивают.","Они ломают стили блоков кода.","Они нарушают поисковые условия."]', 1, 'Large chunks of text increase cognitive load and obscure key details.', 'Большие блоки текста увеличивают когнитивную нагрузку и скрывают ключевые детали.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (232, 58, 'Why are headings useful for scannability?', 'Почему заголовки полезны для быстрого сканирования текста?', '["They are required by compilers.","They act as visual signposts outlining the content hierarchy.","They reduce spelling mistakes.","They replace sitemaps."]', '["Они требуются компиляторам.","Они служат визуальными ориентирами, очерчивающими иерархию контента.","Они уменьшают орфографические ошибки.","Они заменяют карты сайтов."]', 1, 'Headings allow readers to jump directly to sections relevant to their immediate problem.', 'Заголовки позволяют читателям переходить непосредственно к разделам, имеющим отношение к их текущей проблеме.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (59, 15, 'Headings, Paragraphs, & Lists', 'Заголовки, абзацы и списки', 1, '<h2>Writing Structural Elements</h2>
<p>Choosing the correct structural element organizes your writing and assists screen readers in navigating your content.</p>
<h3>Headings (H1 to H6)</h3>
<p>Use headings in sequence (H1 for page title, H2 for main sections, H3 for subsections). Never skip levels (e.g. going from H2 straight to H4) as it confuses document trees.</p>
<h3>Lists</h3>
<ul>
    <li><strong>Numbered (Ordered) Lists:</strong> Use when sequence is important (e.g. installation steps).</li>
    <li><strong>Bulleted (Unordered) Lists:</strong> Use when listing items without chronological order (e.g. feature lists).</li>
</ul>', '<h2>Написание структурных элементов</h2>
<p>Выбор правильного структурного элемента организует ваш текст и помогает экранным дикторам перемещаться по вашему контенту.</p>
<h3>Заголовки (от H1 до H6)</h3>
<p>Используйте заголовки последовательно (H1 для названия страницы, H2 для основных разделов, H3 для подразделов). Никогда не пропускайте уровни (например, переход от H2 сразу к H4), так как это нарушает структуру дерева документа.</p>
<h3>Списки</h3>
<ul>
    <li><strong>Нумерованные (упорядоченные) списки:</strong> Используйте, когда важна последовательность (например, шаги по установке).</li>
    <li><strong>Маркированные (неупорядоченные) списки:</strong> Используйте при перечислении элементов без хронологического порядка (например, списки функций).</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (233, 59, 'When should you use a numbered list instead of a bulleted list?', 'Когда следует использовать нумерованный список вместо маркированного?', '["When the items are longer than one sentence","When the order/sequence of steps is critical","When listing features of a product","Numbered lists are always preferred."]', '["Когда элементы длиннее одного предложения","Когда критически важен порядок/последовательность шагов","При перечислении характеристик продукта","Нумерованные списки всегда предпочтительнее."]', 1, 'Numbered lists represent sequential progression, guiding users step-by-step.', 'Нумерованные списки представляют собой последовательное развитие, направляя пользователей шаг за шагом.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (234, 59, 'What is a best practice for heading levels (H1, H2, H3)?', 'Какова наилучшая практика для уровней заголовков (H1, H2, H3)?', '["Select them based on text size preferences only","Use them sequentially to define document hierarchy without skipping levels","Use only H1 elements throughout","Capitalize every word in H3 headings only"]', '["Выбирать их только на основе предпочтений размера текста","Использовать их последовательно для определения иерархии документа без пропуска уровней","Использовать только элементы H1 повсеместно","Писать каждое слово с заглавной буквы только в заголовках H3"]', 1, 'Sequential heading tags build a coherent tree structure for both SEO and accessibility tools.', 'Последовательные теги заголовков создают понятную древовидную структуру как для SEO, так и для средств доступности (экранных дикторов).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (235, 59, 'Can an H3 element exist directly under an H1 without an intervening H2?', 'Может ли элемент H3 существовать непосредственно под H1 без промежуточного H2?', '["Yes, it is common.","No, it skips a hierarchical level, which breaks document outlines.","Only in footnotes.","Only in code documentation."]', '["Да, это обычное дело.","Нет, это пропускает иерархический уровень, что нарушает структуру документа.","Только в сносках.","Только в документации к коду."]', 1, 'Skipping structural levels compromises document hierarchy and accessibility layouts.', 'Пропуск структурных уровней нарушает иерархию документа и структуру доступности.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (236, 59, 'What is a good guideline for list item lengths?', 'Какова хорошая рекомендация по длине элементов списка?', '["Write full paragraphs inside bullets.","Keep them concise and focused on a single point.","Avoid formatting bullets.","Always make them exactly 10 words."]', '["Писать полные абзацы внутри маркеров.","Делать их краткими и сфокусированными на одном пункте.","Избегать форматирования маркеров.","Всегда делать их ровно из 10 слов."]', 1, 'Concise bullet points are easier to digest than paragraphs stuffed with details.', 'Краткие маркированные пункты усваиваются легче, чем целые абзацы, перегруженные деталями.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (60, 15, 'Code Examples & Callout Boxes', 'Примеры кода и блоки примечаний (Callouts)', 1, '<h2>Formatting Code & Callouts</h2>
<p>Technical writing often requires presenting code or calling out critical warnings.</p>
<h3>Code Formatting</h3>
<p>Code should be marked clearly using monospace fonts. Use inline code blocks for variables or small commands (e.g. <code>npm install</code>). Use fenced code blocks with language indicators for multi-line snippets.</p>
<h3>Callouts (Alerts)</h3>
<p>Use callout panels to highlight warnings, tips, or notes. Avoid overusing them, as too many callouts create visual noise and lose their impact.</p>', '<h2>Форматирование кода и врезок примечаний</h2>
<p>Техническое описание часто требует демонстрации кода или выделения важных предупреждений.</p>
<h3>Форматирование кода</h3>
<p>Код должен быть четко выделен с использованием моноширинных шрифтов. Используйте встроенные (inline) блоки кода для переменных или небольших команд (например, <code>npm install</code>). Используйте огороженные (fenced) блоки кода с указанием языка для многострочных фрагментов.</p>
<h3>Блоки примечаний (Alerts / Callouts)</h3>
<p>Используйте панели примечаний для выделения предупреждений, советов или заметок. Избегайте их чрезмерного использования, так как слишком много примечаний создают визуальный шум и теряют свою значимость.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (237, 60, 'What font style is standard for code blocks?', 'Какой стиль шрифта является стандартным для блоков кода?', '["Serif (e.g. Times New Roman)","Sans-serif (e.g. Arial)","Monospace (e.g. Courier, Consolas)","Cursive"]', '["Serif (например, Times New Roman)","Sans-serif (например, Arial)","Monospace (например, Courier, Consolas)","Курсив"]', 2, 'Monospace fonts ensure character widths align, preserving code indentation and readability.', 'Моноширинные шрифты гарантируют выравнивание ширины символов, сохраняя отступы кода и удобочитаемость.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (238, 60, 'What is an inline code block used for?', 'Для чего используется встроенный (inline) блок кода?', '["A multi-line code script","Highlighting variables, commands, or parameters inside normal sentences","Writing CSS code layouts","Referencing external links"]', '["Многострочный скрипт кода","Выделение переменных, команд или параметров внутри обычных предложений","Написание макетов кода CSS","Ссылка на внешние ресурсы"]', 1, 'Inline formatting (like `code`) visually isolates parameters from standard grammar text.', 'Встроенное форматирование (например, `code`) визуально изолирует параметры от обычного текста.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (239, 60, 'Why should you avoid placing 5 callout boxes on a single page?', 'Почему следует избегать размещения 5 блоков примечаний (callouts) на одной странице?', '["It slows down rendering.","They create visual clutter and dilute the importance of critical warnings.","It violates CSS frameworks.","Callouts can only be used once per site."]', '["Это замедляет рендеринг.","Они создают визуальный хаос и снижают важность критических предупреждений.","Это нарушает правила CSS-фреймворков.","Врезки примечаний могут использоваться только один раз на сайте."]', 1, 'Overuse of alerts causes banner blindness, leading readers to ignore crucial notices.', 'Злоупотребление предупреждениями вызывает баннерную слепоту, заставляя читателей игнорировать критически важные сообщения.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (240, 60, 'Which character is typically used in Markdown to create a fenced code block?', 'Какой символ обычно используется в Markdown для создания многострочного (fenced) блока кода?', '["Asterisk (*)","Hashmark (#)","Backtick (`)","Hyphen (-)"]', '["Звездочка (*)","Решетка (#)","Обратный апостроф (`)","Дефис (-)"]', 2, 'Three consecutive backticks (```) define multi-line code blocks in markdown dialects.', 'Три последовательных обратных апострофа (```) определяют многострочные блоки кода в разметке Markdown.');

INSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (16, 4, 'Module 3: Writing Clearly', 'Модуль 3: Ясность изложения', 3);
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (61, 16, 'Active Voice vs Passive Voice', 'Активный залог против пассивного залога', 1, '<h2>Writing in the Active Voice</h2>
<p>Writing in the active voice makes your documentation clearer, shorter, and more direct.</p>
<h3>Active vs Passive</h3>
<ul>
    <li><strong>Active Voice:</strong> The subject of the sentence performs the action (e.g. "Click the button to save changes.").</li>
    <li><strong>Passive Voice:</strong> The action is performed on the subject (e.g. "The button should be clicked to save changes.").</li>
</ul>
<p>Active sentences identify who or what performs the action, making instructions feel immediate and unambiguous.</p>', '<h2>Пишем в активном залоге</h2>
<p>Написание текстов в активном (действительном) залоге делает вашу документацию более четкой, краткой и прямой.</p>
<h3>Активный залог против пассивного</h3>
<ul>
    <li><strong>Активный залог (Active Voice):</strong> Подлежащее в предложении совершает действие (например, «Нажмите кнопку, чтобы сохранить изменения» / «Click the button to save changes» — в английском языке императив относится к активному залогу).</li>
    <li><strong>Пассивный залог (Passive Voice):</strong> Действие совершается над подлежащим (например, «Кнопка должна быть нажата для сохранения изменений» / «The button should be clicked to save changes»).</li>
</ul>
<p>Активные предложения определяют, кто или что выполняет действие, благодаря чему инструкции воспринимаются немедленно и однозначно.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (241, 61, 'Which of the following is written in the ACTIVE voice?', 'Что из следующего написано в АКТИВНОМ залоге?', '["The configuration file must be updated by the administrator.","The database was restarted by the system.","Update the configuration file.","A token will be returned by the server."]', '["Файл конфигурации должен быть обновлен администратором.","База данных была перезапущена системой.","Обновите файл конфигурации.","Токен будет возвращен сервером."]', 2, 'Update the configuration file is active, direct, and imperative.', '«Обновите файл конфигурации» (Update the configuration file) — это активное, прямое повествование в повелительном наклонении.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (242, 61, 'Why is active voice preferred in instructions?', 'Почему активный залог предпочтителен в инструкциях?', '["It sounds more scientific.","It is direct, uses fewer words, and clearly states who or what is performing the action.","It is easier to translate to latin.","It is required by compiler styles."]', '["Это звучит более научно.","Он прямой, использует меньше слов и четко указывает, кто или что выполняет действие.","Его легче перевести на латынь.","Это требуется стилями компилятора."]', 1, 'Active voice makes actions immediate, reducing ambiguities about who performs the task.', 'Активный залог делает действия прямыми, уменьшая двусмысленность в отношении того, кто выполняет задачу.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (243, 61, 'Identify the passive sentence:', 'Определите пассивное предложение:', '["Run the script.","The server logs the error.","An error is logged by the server.","We recommend indexing."]', '["Запустите скрипт.","Сервер записывает ошибку в лог.","Ошибка записывается в лог сервером.","Мы рекомендуем индексирование."]', 2, 'An error (object) is logged (action) by the server (agent) is passive.', '«Ошибка (объект) записывается в лог (действие) сервером (субъект)» является пассивным залогом.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (244, 61, 'Which grammatical voice makes sentences shorter on average?', 'Какой грамматический залог делает предложения в среднем короче?', '["Passive voice","Active voice","Conditional voice","Subjunctive voice"]', '["Пассивный залог","Активный залог","Условное наклонение","Сослагательное наклонение"]', 1, 'Active voice eliminates auxiliary helping verbs (e.g., ''should be done by''), tightening paragraphs.', 'Активный залог исключает вспомогательные глаголы (например, «должно быть сделано кем-то»), делая абзацы более лаконичными.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (62, 16, 'Eliminating Wordiness & Fluff', 'Устранение многословия и «воды»', 1, '<h2>Writing Concisely</h2>
<p>Conciseness is key in technical docs. Every word should earn its place on the page. Eliminating wordiness saves your reader time.</p>
<h3>Common Wordy Phrases & Alternatives</h3>
<ul>
    <li>"In order to" -> <strong>"To"</strong></li>
    <li>"Due to the fact that" -> <strong>"Because"</strong></li>
    <li>"With the exception of" -> <strong>"Except"</strong></li>
    <li>"At this point in time" -> <strong>"Now"</strong></li>
</ul>
<p>Review your drafts and remove words that don''t add functional value.</p>', '<h2>Пишем лаконично</h2>
<p>Лаконичность (краткость) — ключевой фактор в технической документации. Каждое слово должно заслуживать свое место на странице. Устранение многословия экономит время вашего читателя.</p>
<h3>Распространенные многословные фразы и альтернативы</h3>
<ul>
    <li>«In order to» (для того чтобы) -> <strong>«To»</strong> (чтобы)</li>
    <li>«Due to the fact that» (в связи с тем фактом, что) -> <strong>«Because»</strong> (так как / потому что)</li>
    <li>«With the exception of» (за исключением) -> <strong>«Except»</strong> (кроме)</li>
    <li>«At this point in time» (в данный момент времени) -> <strong>«Now»</strong> (сейчас)</li>
</ul>
<p>Просматривайте свои черновики и удаляйте слова, которые не несут функциональной ценности.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (245, 62, 'What is a concise alternative to the phrase ''in order to''?', 'Какова лаконичная альтернатива фразе ''in order to''?', '["for the purpose of","to","so that it could","in accordance with"]', '["for the purpose of","to","so that it could","in accordance with"]', 1, 'Replacing ''in order to'' with ''to'' tightens the sentence without changing meaning.', 'Замена ''in order to'' на ''to'' делает предложение более сжатым без изменения смысла.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (246, 62, 'Which sentence is most concise?', 'Какое предложение является наиболее лаконичным?', '["Click the button now in order to save your work.","Due to the fact that changes are unsaved, click Save.","Click Save to store your changes.","At this point in time, it is recommended that you click the button."]', '["Нажмите кнопку сейчас, для того чтобы сохранить свою работу.","В связи с тем фактом, что изменения не сохранены, нажмите Сохранить.","Нажмите Сохранить для записи изменений.","В данный момент времени рекомендуется, чтобы вы нажали эту кнопку."]', 2, 'Click Save to store your changes is direct, concise, and lacks fluff.', '«Нажмите Сохранить для записи изменений» — это прямое, лаконичное предложение без лишней «воды».');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (247, 62, 'What is ''fluff'' in technical writing?', 'Что такое «вода» (fluff) в техническом тексте?', '["CSS spacing styles","Unnecessary words or filler phrases that do not add value or information","Image files","Unused variables"]', '["Стили отступов в CSS","Ненужные слова или фразы-заполнители, которые не несут ценности или информации","Графические файлы","Неиспользуемые переменные"]', 1, 'Fluff refers to filler words that increase reading duration without providing utility.', '«Вода» — это слова-заполнители, которые увеличивают время чтения, не принося практической пользы.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (248, 62, 'Why does conciseness matter in product guides?', 'Почему краткость важна в руководствах к продуктам?', '["It makes pages look empty.","It allows users to read, understand, and complete tasks faster.","It is required by search engine indexes.","It reduces font size requirements."]', '["Она заставляет страницы выглядеть пустыми.","Она позволяет пользователям быстрее читать, понимать и выполнять задачи.","Она требуется индексами поисковых систем.","Она снижает требования к размеру шрифта."]', 1, 'Readers skim docs to solve issues; concise copy delivers answers in fewer seconds.', 'Читатели бегло просматривают документацию для решения проблем; лаконичный текст дает ответы за меньшее количество секунд.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (63, 16, 'Using Direct Action Verbs', 'Использование прямых глаголов действия', 1, '<h2>Writing Action-Oriented Text</h2>
<p>Technical instructions should start with clear, direct action verbs (imperatives). This guides users through tasks step-by-step.</p>
<h3>Nominalization (Verbs turned into nouns)</h3>
<p>Nominalizations weaken sentences. Instead of using nouns, convert them back to strong verbs:</p>
<ul>
    <li>"Perform an update to the database" -> <strong>"Update the database"</strong></li>
    <li>"Conduct a review of the logs" -> <strong>"Review the logs"</strong></li>
    <li>"Make a selection of the file" -> <strong>"Select the file"</strong></li>
</ul>', '<h2>Пишем текст, ориентированный на действие</h2>
<p>Технические инструкции должны начинаться с четких, прямых глаголов действия (в повелительном наклонении). Это ведет пользователей по шагам выполнения задачи.</p>
<h3>Номинализация (превращение глаголов в существительные)</h3>
<p>Номинализации (отглагольные существительные) ослабляют предложения. Вместо существительных верните их к сильным глаголам:</p>
<ul>
    <li>«Perform an update to the database» (выполнить обновление базы данных) -> <strong>«Update the database»</strong> (обновить базу данных)</li>
    <li>«Conduct a review of the logs» (провести проверку логов) -> <strong>«Review the logs»</strong> (проверить логи)</li>
    <li>«Make a selection of the file» (сделать выбор файла) -> <strong>«Select the file»</strong> (выбрать файл)</li>
</ul>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (249, 63, 'What is nominalization?', 'Что такое номинализация?', '["Naming variables correctly","The practice of turning verbs into nouns, which weakens sentences","Translating code strings","Listing categories"]', '["Правильное именование переменных","Практика превращения глаголов в существительные, что ослабляет предложения","Перевод строк кода","Перечисление категорий"]', 1, 'Nominalization replaces active verbs with weak verb+noun phrases (e.g. make a decision instead of decide).', 'Номинализация заменяет активные глаголы слабыми словосочетаниями вида «глагол + существительное» (например, «принять решение» вместо «решить»).');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (250, 63, 'Which of the following uses a strong direct action verb?', 'Что из следующего использует сильный прямой глагол действия?', '["Conduct an evaluation of the output.","Evaluate the output.","Make a comparison of the outputs.","Do a check on the output."]', '["Conduct an evaluation of the output. (Провести оценку вывода.)","Evaluate the output. (Оценить вывод.)","Make a comparison of the outputs. (Сделать сравнение выводов.)","Do a check on the output. (Выполнить проверку вывода.)"]', 1, 'Evaluate the output uses a single active action verb.', '«Evaluate the output» (Оценить вывод) использует один активный глагол действия.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (251, 63, 'Instructions should typically begin with which verb form?', 'С какой глагольной формы обычно должны начинаться инструкции?', '["Imperative (direct command)","Gerund (-ing form)","Passive participle","Future conditional"]', '["Повелительное наклонение / Императив (прямая команда)","Герундий (форма на -ing)","Страдательное причастие","Будущее условное время"]', 0, 'Imperative form (e.g. Click, Open, Type) tells the reader exactly what action to take next.', 'Повелительная форма (например, Нажмите, Откройте, Введите) говорит читателю, какое именно действие нужно совершить дальше.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (252, 63, 'What is a benefit of replacing ''perform an installation'' with ''install''?', 'В чем преимущество замены выражения ''perform an installation'' на ''install''?', '["It looks more formal.","It is direct, active, and cuts unnecessary words.","It increases vocabulary variety.","It is easier to style."]', '["Это выглядит более официально.","Это прямо, активно и сокращает ненужные слова.","Это увеличивает разнообразие словарного запаса.","Это легче стилизовать."]', 1, 'It simplifies grammar, making the instructions easier to follow.', 'Это упрощает грамматику, делая инструкции более понятными.');
INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (64, 16, 'Proofreading & Style Guides', 'Корректура и руководства по стилю (Style Guides)', 1, '<h2>Reviewing and Styling Content</h2>
<p>Writing is only half the battle. Editing and styling ensure your documentation meets professional standards.</p>
<h3>Proofreading Checklist</h3>
<ul>
    <li><strong>Check links:</strong> Ensure all hyperlinks are functional.</li>
    <li><strong>Verify steps:</strong> Follow your own instructions on a clean setup to verify accuracy.</li>
    <li><strong>Grammar & Spelling:</strong> Clear out typos.</li>
</ul>
<h3>Style Guides</h3>
<p>Style guides (e.g. Microsoft Style Guide, Google Developer Style Guide) establish rules for capitalization, terminology, punctuation, and formatting, keeping large documentation bases consistent.</p>', '<h2>Вычитка и стилистика контента</h2>
<p>Написание текста — это лишь половина дела. Редактирование и стилистика гарантируют, что ваша документация соответствует профессиональным стандартам.</p>
<h3>Контрольный список корректуры (Proofreading Checklist)</h3>
<ul>
    <li><strong>Проверьте ссылки:</strong> Убедитесь, что все гиперссылки работают.</li>
    <li><strong>Проверьте шаги:</strong> Выполните собственные инструкции на чистой системе, чтобы подтвердить их точность.</li>
    <li><strong>Грамматика и орфография:</strong> Исправьте опечатки.</li>
</ul>
<h3>Руководства по стилю (Style Guides)</h3>
<p>Руководства по стилю (например, Microsoft Style Guide, Google Developer Style Guide) устанавливают правила капитализации, терминологии, пунктуации и форматирования, обеспечивая единообразие крупных баз документации.</p>', 15);
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (253, 64, 'What is a main purpose of a documentation Style Guide?', 'Какова основная цель руководства по стилю документации (Style Guide)?', '["To recommend database schemas","To maintain consistency in formatting, tone, and terminology across writers","To design website logos","To host documentation servers"]', '["Рекомендовать схемы баз данных","Поддерживать единообразие форматирования, тона и терминологии у разных авторов","Проектировать логотипы веб-сайтов","Хостить серверы документации"]', 1, 'Style guides align multiple writers on standard terms, punctuation, and structural rules.', 'Руководства по стилю объединяют команду авторов вокруг стандартных терминов, пунктуации и структурных правил.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (254, 64, 'What is a critical task during proofreading technical instructions?', 'Какая задача является критически важной при вычитке технических инструкций?', '["Writing next week''s layout plans","Physically executing every step to ensure they work exactly as written","Checking database server status","Changing the design palette"]', '["Написание планов разметки на следующую неделю","Физическое выполнение каждого шага для проверки, работают ли они в точности так, как написано","Проверка статуса сервера базы данных","Изменение палитры дизайна"]', 1, 'Validating steps yourself catches missing assumptions and outdated codes before users encounter them.', 'Самостоятельная проверка шагов выявляет упущенные предположения и устаревший код до того, как с ними столкнутся пользователи.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (255, 64, 'Which style guide is widely used for tech/software documentation?', 'Какое руководство по стилю широко используется для технической/программной документации?', '["AP Stylebook","Chicago Manual of Style","Microsoft Writing Style Guide / Google Developer Style Guide","MLA Style Manual"]', '["AP Stylebook","Chicago Manual of Style","Microsoft Writing Style Guide / Google Developer Style Guide","MLA Style Manual"]', 2, 'Microsoft and Google publish industry-standard writing guidelines for software and hardware docs.', 'Компании Microsoft и Google публикуют отраслевые стандарты руководств по написанию документации для программного и аппаратного обеспечения.');
INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (256, 64, 'What should you do after finishing your first draft?', 'Что нужно сделать после завершения работы над первым черновиком?', '["Publish it immediately.","Set it aside, then proofread and edit it for clarity and correctness.","Delete it and start over.","Ask developers to rewrite it."]', '["Немедленно опубликовать его.","Отложить его в сторону, а затем вычитать и отредактировать для ясности и правильности.","Удалить его и начать заново.","Попросить разработчиков переписать его."]', 1, 'Editing is essential; self-reviewing drafts reveals wordy sentences, confusing structures, and typos.', 'Редактирование имеет важное значение; самостоятельный обзор черновиков выявляет многословные предложения, запутанные структуры и опечатки.');
INSERT INTO notes (user_id, lesson_id, content) VALUES (1, 1, 'Variables are like containers for storing data values. In JS we use let, const, and var. Prefer const by default.');
INSERT INTO notes (user_id, lesson_id, content) VALUES (1, 2, 'Scope determines the accessibility of variables. Block scope is introduced by let and const.');
