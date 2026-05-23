const fs = require('fs');
const bcrypt = require('bcryptjs');

const saltRounds = 10;
const passwordHash = bcrypt.hashSync('demo1234', saltRounds);

const translationsRu = JSON.parse(fs.readFileSync('db/translations_ru.json', 'utf8'));

let sql = `
-- Pre-seeded user
INSERT INTO users (email, password_hash, name, role, xp, level, current_streak, last_activity) 
VALUES ('demo@lms.com', '${passwordHash}', 'Demo User', 'student', 847, 'Scholar', 12, datetime('now', '-1 hours'));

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
`;

const lessonsData = [];

// ==========================================
// COURSE 1: JAVASCRIPT FUNDAMENTALS
// ==========================================

// Module 1: Variables & Types
lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 1: Variables & Types",
    moduleOrder: 1,
    title: "Declaring Variables (let, const, var)",
    duration: 15,
    content: `<h2>Understanding Variable Declarations</h2>
<p>JavaScript offers three keywords to declare variables: <code>var</code>, <code>let</code>, and <code>const</code>. Understanding their scope and hoisting behaviors is essential for writing clean, bug-free code.</p>
<h3>var</h3>
<p>Historically, <code>var</code> was the only way to declare variables. It is function-scoped (or globally scoped if declared outside a function) and is hoisted to the top of its scope. Hoisting means the declaration is processed before code execution, initialized with <code>undefined</code>.</p>
<h3>let and const</h3>
<p>Introduced in ES6, <code>let</code> and <code>const</code> are block-scoped, meaning they only exist within the curly braces <code>{}</code> in which they are defined. They are also hoisted, but they are placed in a "Temporal Dead Zone" (TDZ) and cannot be accessed before their declaration line is executed.</p>
<ul>
    <li><strong>let:</strong> Allows re-assignment of values. Use this when the value of the variable will change over time.</li>
    <li><strong>const:</strong> Prevents re-assignment. It represents a constant reference. Note that object properties or array elements of a <code>const</code> variable can still be modified.</li>
</ul>`,
    questions: [
        {
            question: "Which keyword introduces block scope and allows reassignment?",
            options: ["var", "let", "const", "def"],
            correct: 1,
            explanation: "let is block-scoped and allows its value to be re-assigned later."
        },
        {
            question: "What happens if you try to reassign a variable declared with const?",
            options: ["It silently fails.", "It creates a global variable.", "It throws a TypeError.", "It re-declares the variable as let."],
            correct: 2,
            explanation: "Assigning to a const variable throws a TypeError: Assignment to constant variable."
        },
        {
            question: "What is the scope of a variable declared with var?",
            options: ["Block scope", "Global scope only", "Function scope (or global if declared outside)", "Lexical scope only"],
            correct: 2,
            explanation: "var variables are function-scoped, ignoring block boundaries like if statements or loops."
        },
        {
            question: "What is the Temporal Dead Zone (TDZ) in JavaScript?",
            options: ["The period between entering scope and the variable declaration being evaluated", "The time a server takes to process requests", "A state where variables are garbage-collected", "The zone inside asynchronous functions where variables expire"],
            correct: 0,
            explanation: "The TDZ is the period of execution where let or const variables are in scope but cannot be accessed before their declaration line is reached."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 1: Variables & Types",
    moduleOrder: 1,
    title: "Primitive & Object Types",
    duration: 15,
    content: `<h2>JavaScript Data Types</h2>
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
<p>Objects are mutable collections of properties and are passed by reference. Arrays, functions, and standard key-value maps are all structural object types in JavaScript.</p>`,
    questions: [
        {
            question: "Which of the following is NOT a primitive data type in JavaScript?",
            options: ["String", "Array", "Boolean", "Symbol"],
            correct: 1,
            explanation: "Arrays are structural object types, whereas String, Boolean, and Symbol are primitives."
        },
        {
            question: "What does typeof null return in JavaScript?",
            options: ["'null'", "'undefined'", "'object'", "'string'"],
            correct: 2,
            explanation: "typeof null returns 'object'. This is a historical bug in JavaScript that was never fixed to maintain backward compatibility."
        },
        {
            question: "Which type is used to represent integers of arbitrary precision?",
            options: ["Number", "Float", "Decimal", "BigInt"],
            correct: 3,
            explanation: "BigInt was introduced to represent whole numbers larger than 2^53 - 1 safely."
        },
        {
            question: "How are primitive values compared in JavaScript?",
            options: ["By reference", "By value", "By type only", "By identity in memory"],
            correct: 1,
            explanation: "Primitives are compared by value. Two strings are equal if they contain the exact same characters."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 1: Variables & Types",
    moduleOrder: 1,
    title: "Type Coercion & Comparison (== vs ===)",
    duration: 15,
    content: `<h2>Understanding Comparison Operators</h2>
<p>JavaScript supports both loose comparison (<code>==</code>) and strict comparison (<code>===</code>). The difference lies in how they handle operands of different types.</p>
<h3>Type Coercion</h3>
<p>Type coercion is the automatic or implicit conversion of values from one data type to another. For example, when adding a number and a string (<code>5 + '5'</code>), JavaScript coerces the number to a string and returns <code>'55'</code>.</p>
<h3>Loose Equality (==)</h3>
<p>The loose equality operator compares two values for equality after performing type conversion if the types are different. This can lead to unexpected behaviors:</p>
<pre><code>0 == false // true
'' == 0    // true
null == undefined // true
</code></pre>
<h3>Strict Equality (===)</h3>
<p>The strict equality operator compares both the values and the types. No type coercion occurs. If the types are different, it returns <code>false</code>. It is highly recommended to use <code>===</code> to avoid bugs.</p>`,
    questions: [
        {
            question: "What is the main difference between == and ===?",
            options: ["== performs type coercion before comparing; === does not.", "=== performs type coercion; == does not.", "== is faster than ===.", "=== compares references; == compares values."],
            correct: 0,
            explanation: "== attempts to convert different types to a common type before comparison, while === checks both type and value equality without coercion."
        },
        {
            question: "What is the result of '5' == 5 and '5' === 5?",
            options: ["false and false", "true and true", "true and false", "false and true"],
            correct: 2,
            explanation: "'5' == 5 evaluates to true because the string '5' is coerced to the number 5. '5' === 5 evaluates to false because they are of different types (string vs number)."
        },
        {
            question: "What does null == undefined evaluate to?",
            options: ["true", "false", "TypeError", "undefined"],
            correct: 0,
            explanation: "Using loose equality (==), null and undefined are equal to each other."
        },
        {
            question: "What is the result of [] == false?",
            options: ["true", "false", "TypeError", "undefined"],
            correct: 0,
            explanation: "An empty array is coerced to an empty string, which is then coerced to 0, matching the coercion of false to 0. Hence, it evaluates to true."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 1: Variables & Types",
    moduleOrder: 1,
    title: "Template Literals & Methods",
    duration: 15,
    content: `<h2>String Manipulation & Templates</h2>
<p>Strings are a core primitive type. ES6 introduced template literals to make string formatting, concatenation, and multi-line strings much cleaner.</p>
<h3>Template Literals</h3>
<p>Template literals are enclosed in backticks (<code>\`</code>) instead of single or double quotes. They allow you to embed expressions directly using the syntax <code>\${expression}</code>.</p>
<pre><code>const name = "Alice";
console.log(\`Hello, \${name}!\`); // "Hello, Alice!"
</code></pre>
<h3>Essential String Methods</h3>
<p>JavaScript provides many built-in methods to manipulate strings:</p>
<ul>
    <li><code>indexOf(substring)</code>: Returns the index of the first occurrence of the substring.</li>
    <li><code>slice(start, end)</code>: Extracts a section of a string and returns it as a new string.</li>
    <li><code>replace(target, replacement)</code>: Replaces occurrences of a substring.</li>
    <li><code>trim()</code>: Removes whitespace from both ends of the string.</li>
</ul>`,
    questions: [
        {
            question: "Which characters are used to define a template literal?",
            options: ["Single quotes ('')", "Double quotes (\"\")", "Backticks (``)", "Parentheses (())"],
            correct: 2,
            explanation: "Backticks (``) are used to define template literals in JavaScript."
        },
        {
            question: "How do you embed an expression inside a template literal?",
            options: ["#(expression)", "${expression}", "{{expression}}", "[expression]"],
            correct: 1,
            explanation: "The syntax ${expression} is used to inject dynamic variables and expressions into a template literal."
        },
        {
            question: "What does the String method slice(1, 4) do?",
            options: ["Extracts characters from index 1 up to (but not including) index 4", "Extracts characters from index 1 to 4 inclusive", "Removes characters from index 1 to 4", "Splits the string into 4 parts starting from index 1"],
            correct: 0,
            explanation: "slice(start, end) extracts text starting at 'start' up to, but not including, the 'end' index."
        },
        {
            question: "Which method removes whitespace from both ends of a string?",
            options: ["strip()", "clean()", "trim()", "truncate()"],
            correct: 2,
            explanation: "The trim() method removes whitespace characters from the beginning and the end of a string."
        }
    ]
});

// Module 2: Functions & Scope
lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 2: Functions & Scope",
    moduleOrder: 2,
    title: "Function Declarations vs Expressions",
    duration: 15,
    content: `<h2>Defining Functions</h2>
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
</code></pre>`,
    questions: [
        {
            question: "Which function type can be called before its definition in the code?",
            options: ["Function Expression", "Function Declaration", "Arrow Function", "Anonymous Function"],
            correct: 1,
            explanation: "Function Declarations are fully hoisted, allowing them to be invoked anywhere in their containing scope."
        },
        {
            question: "What type of error is thrown when calling a const-assigned function expression before its declaration?",
            options: ["TypeError", "ReferenceError", "SyntaxError", "RangeError"],
            correct: 1,
            explanation: "It throws a ReferenceError because the variable is in the Temporal Dead Zone (TDZ) and hasn't been initialized."
        },
        {
            question: "What is an anonymous function?",
            options: ["A function with no name", "A function that cannot be called", "A function declared without the function keyword", "A function that has no parameters"],
            correct: 0,
            explanation: "An anonymous function is a function defined without an explicit identifier/name."
        },
        {
            question: "Which keyword can be used inside a function to return a value to the caller?",
            options: ["give", "send", "return", "output"],
            correct: 2,
            explanation: "The return statement ends function execution and specifies a value to be returned to the function caller."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 2: Functions & Scope",
    moduleOrder: 2,
    title: "Arrow Functions & Lexical this",
    duration: 15,
    content: `<h2>Modern JavaScript Arrow Functions</h2>
<p>ES6 introduced arrow functions (<code>() => {}</code>), which provide a shorter syntax and change how the <code>this</code> keyword behaves.</p>
<h3>Syntax Shortcuts</h3>
<p>If an arrow function has only one parameter, parenthese are optional. If it contains only a single expression, the curly braces and the <code>return</code> keyword can be omitted:</p>
<pre><code>const double = x => x * 2;
</code></pre>
<h3>Lexical this</h3>
<p>Standard functions define their own <code>this</code> context based on how they are called (e.g. as a method, globally, or with call/apply). Arrow functions do not have their own <code>this</code> binding. Instead, they inherit <code>this</code> from their surrounding lexical scope. This is extremely useful for callbacks, especially inside classes or event handlers.</p>`,
    questions: [
        {
            question: "How do arrow functions determine the value of 'this'?",
            options: ["Based on the object that calls them", "They inherit it from their enclosing lexical context.", "It is always undefined.", "It is always the global window object."],
            correct: 1,
            explanation: "Arrow functions do not have their own 'this'. They capture the 'this' value of the enclosing execution context."
        },
        {
            question: "Which of the following is a valid arrow function shorthand for: (x) => { return x + 1; }?",
            options: ["x => x + 1", "x => { x + 1 }", "() => x + 1", "x -> x + 1"],
            correct: 0,
            explanation: "If there is only one argument, parentheses can be omitted, and with a single expression, the braces and return keyword are implied."
        },
        {
            question: "Can arrow functions be used as constructors with the 'new' keyword?",
            options: ["Yes, always.", "Yes, if they have a name.", "No, they throw a TypeError.", "No, they return null instead of an object."],
            correct: 2,
            explanation: "Arrow functions lack a prototype property and a constructor construct, meaning they cannot be invoked with 'new'."
        },
        {
            question: "Do arrow functions have their own 'arguments' object?",
            options: ["Yes, just like normal functions.", "No, they inherit it from the parent scope.", "Yes, but only in strict mode.", "No, they use parameters instead."],
            correct: 1,
            explanation: "Arrow functions do not have their own 'arguments' object. They inherit 'arguments' lexically from their enclosing scope."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 2: Functions & Scope",
    moduleOrder: 2,
    title: "Understanding Scope & Scope Chain",
    duration: 15,
    content: `<h2>Understanding Scope</h2>
<p>Scope determines the visibility and accessibility of variables and functions in different parts of your code.</p>
<h3>Types of Scope</h3>
<ul>
    <li><strong>Global Scope:</strong> Variables declared outside of any function or block are globally accessible.</li>
    <li><strong>Function Scope:</strong> Variables declared within a function using <code>var</code>, <code>let</code>, or <code>const</code> are local to that function.</li>
    <li><strong>Block Scope:</strong> Variables declared with <code>let</code> or <code>const</code> inside curly braces <code>{}</code> are only accessible inside that block.</li>
</ul>
<h3>The Scope Chain</h3>
<p>When resolving a variable, JavaScript starts at the current inner-most scope and searches outwards through nested scopes until it finds the variable or reaches the global scope. If the variable is not found anywhere, a <code>ReferenceError</code> is thrown.</p>`,
    questions: [
        {
            question: "What is block scope in JavaScript?",
            options: ["Variables only accessible inside functions", "Variables only accessible inside curly braces ({})", "Variables accessible anywhere in the script", "Variables stored in the browser storage"],
            correct: 1,
            explanation: "Block scope restricts variable accessibility to the specific block (e.g. inside an if, for, or raw curly braces) where it was defined using let or const."
        },
        {
            question: "What happens if a variable is not found in the local scope?",
            options: ["The engine looks in the parent/outer scopes.", "It immediately throws an error.", "It creates a variable with a value of null.", "It restarts the function execution."],
            correct: 0,
            explanation: "JavaScript traverses the scope chain outwards, looking at parent scopes until it finds the variable or reaches the global scope."
        },
        {
            question: "Which declaration keyword does NOT respect block scope?",
            options: ["let", "const", "var", "class"],
            correct: 2,
            explanation: "var is function-scoped and does not recognize block bounds."
        },
        {
            question: "What is lexical scope?",
            options: ["Scope determined at runtime during execution", "Scope determined at compile time by the placement of variables in source code", "Scope that changes dynamically based on function callers", "Scope limited to class definitions only"],
            correct: 1,
            explanation: "Lexical scope means that nested functions have access to variables declared in their outer scope based on where they are written in the code."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 2: Functions & Scope",
    moduleOrder: 2,
    title: "Closures & Lexical Environments",
    duration: 15,
    content: `<h2>Mastering Closures</h2>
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
</ul></p>`,
    questions: [
        {
            question: "What is a closure in JavaScript?",
            options: ["A function that returns another function", "The combination of a function and its lexical environment", "A method to close database connections", "A strict mode restriction"],
            correct: 1,
            explanation: "A closure allows an inner function to remember and access variables from its outer scope even after the outer function has completed execution."
        },
        {
            question: "In the counter example, why does 'count' persist after 'makeCounter' finishes?",
            options: ["Because 'count' is a global variable", "Because the returned function maintains a closure over the lexical environment of 'makeCounter'", "Because JavaScript does not delete unused variables", "Because it is stored in the session cookie"],
            correct: 1,
            explanation: "The returned function holds a reference to the environment where 'count' was created, preventing garbage collection of 'count'."
        },
        {
            question: "What is a primary benefit of using closures?",
            options: ["Faster loop executions", "Reducing memory footprint of scripts", "Data encapsulation and private variables", "Auto-formatting code styles"],
            correct: 2,
            explanation: "Closures allow developers to simulate private variables, exposing only authorized methods to modify internal state."
        },
        {
            question: "Can a closure access variables from an outer function that has already returned?",
            options: ["Yes, this is the core characteristic of closures.", "No, it throws a ReferenceError.", "Only if they were declared with var.", "Only in asynchronous functions."],
            correct: 0,
            explanation: "Yes, closures capture and preserve variable references from their containing scope after the outer function executes."
        }
    ]
});

// Module 3: Arrays & Objects
lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 3: Arrays & Objects",
    moduleOrder: 3,
    title: "Array Methods (map, filter, reduce)",
    duration: 15,
    content: `<h2>Functional Array Operations</h2>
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
<p>The <code>reduce()</code> method executes a user-supplied "reducer" callback function on each element of the array, passing in the return value from the calculation on the preceding element. The final result of running the reducer across all elements is a single value.</p>`,
    questions: [
        {
            question: "Which array method returns a new array of the same length containing modified values?",
            options: ["filter", "forEach", "map", "reduce"],
            correct: 2,
            explanation: "map() transforms each element in an array and returns a new array of identical length."
        },
        {
            question: "What does the filter() method do?",
            options: ["Modifies every element in place", "Returns a new array containing elements that pass a test condition", "Combines all elements into a single value", "Finds the index of the first matching element"],
            correct: 1,
            explanation: "filter() returns a subset of elements that return true for the callback predicate."
        },
        {
            question: "What is the purpose of the second argument of reduce()?",
            options: ["The callback function", "The index to start at", "The initial value of the accumulator", "The length constraint"],
            correct: 2,
            explanation: "The second parameter of reduce specifies the initial value of the accumulator on the first call."
        },
        {
            question: "Does map() mutate the original array?",
            options: ["No, it returns a new array.", "Yes, it modifies the elements in place.", "Only if declared with let.", "Yes, if the array contains objects."],
            correct: 0,
            explanation: "map() is pure and does not mutate the array it is called on; it returns a fresh array."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 3: Arrays & Objects",
    moduleOrder: 3,
    title: "Working with Objects",
    duration: 15,
    content: `<h2>Understanding JavaScript Objects</h2>
<p>Objects are key-value collections that form the backbone of JavaScript. They can be created using the literal syntax <code>{}</code>.</p>
<h3>Accessing Properties</h3>
<p>Properties can be accessed using either dot notation (<code>obj.property</code>) or bracket notation (<code>obj['property']</code>).</p>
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
</ul>`,
    questions: [
        {
            question: "Which notation MUST be used if the property name is stored in a variable?",
            options: ["Dot notation", "Bracket notation", "Arrow notation", "String notation"],
            correct: 1,
            explanation: "Bracket notation resolves the expression inside the brackets to determine the property key dynamically."
        },
        {
            question: "What is returned by Object.keys(obj)?",
            options: ["An array of keys", "An array of values", "An array of arrays of keys and values", "A JSON string"],
            correct: 0,
            explanation: "Object.keys() returns an array containing the enumerable string-keyed property names of the object."
        },
        {
            question: "What is the output of Object.values({ a: 1, b: 2 })?",
            options: ["['a', 'b']", "[1, 2]", "[['a', 1], ['b', 2]]", "{ a: 1, b: 2 }"],
            correct: 1,
            explanation: "Object.values() returns the values of the object's properties, which are [1, 2]."
        },
        {
            question: "How do you check if a property exists directly on an object?",
            options: ["obj.hasProperty('key')", "'key' in obj", "obj.exists('key')", "obj.find('key')"],
            correct: 1,
            explanation: "The 'in' operator checks if the specified property is in the object or its prototype chain."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 3: Arrays & Objects",
    moduleOrder: 3,
    title: "Destructuring & Spread Operators",
    duration: 15,
    content: `<h2>Destructuring & Spread Syntax</h2>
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
</code></pre>`,
    questions: [
        {
            question: "Which operator is represented by three consecutive dots (...) in JavaScript?",
            options: ["Rest/Spread operator", "Elision operator", "Concat operator", "Iterative operator"],
            correct: 0,
            explanation: "The triple dot syntax is the spread or rest operator, depending on where and how it is applied."
        },
        {
            question: "What is the output of destructuring: const { a, b } = { a: 5 }? What is 'b'?",
            options: ["null", "undefined", "ReferenceError", "0"],
            correct: 1,
            explanation: "Destructuring a property that doesn't exist on the object assigns undefined to the variable."
        },
        {
            question: "How do you merge two objects, obj1 and obj2, into a new object using the spread operator?",
            options: ["const newObj = obj1 + obj2;", "const newObj = {...obj1, ...obj2};", "const newObj = [obj1, obj2];", "const newObj = merge(obj1, obj2);"],
            correct: 1,
            explanation: "Spreading both objects inside curly braces merges their properties into a new object."
        },
        {
            question: "What is the 'rest' parameter syntax in functions?",
            options: ["It pauses function execution.", "It gathers remaining arguments into an array.", "It acts as a return keyword.", "It resets function variables."],
            correct: 1,
            explanation: "When used in function parameter definitions, ... gathers all remaining arguments into a standard JS array."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 3: Arrays & Objects",
    moduleOrder: 3,
    title: "Value vs Reference Copying",
    duration: 15,
    content: `<h2>References and Memory in JavaScript</h2>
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
</ul>`,
    questions: [
        {
            question: "What happens when you copy an object variable (let b = a)?",
            options: ["A complete deep copy is created.", "A shallow copy is created.", "The variable 'b' receives a reference pointing to the same object in memory.", "It throws a compiler warning."],
            correct: 2,
            explanation: "Object variables store memory references, so copying the variable copies the address, not the object data."
        },
        {
            question: "Which function performs a deep copy of an object native to modern JavaScript?",
            options: ["Object.assign()", "Spread operator ({...obj})", "structuredClone()", "Object.freeze()"],
            correct: 2,
            explanation: "structuredClone() is the built-in modern API to safely deep-copy objects and nested structures."
        },
        {
            question: "Why does altering obj2.key change obj1.key if obj2 was defined as obj2 = obj1?",
            options: ["Because they share the same memory reference.", "Because JS automatically updates all variables.", "Because object properties are global.", "Because let variables are mutable by definition."],
            correct: 0,
            explanation: "Both variables reference the exact same memory address. Any changes made through either variable alter the shared target."
        },
        {
            question: "Which values are copied by value in JavaScript?",
            options: ["Arrays", "Objects", "Primitives", "Functions"],
            correct: 2,
            explanation: "Primitives are stored directly on the stack and duplicated entirely when copied."
        }
    ]
});

// Module 4: DOM Manipulation
lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 4: DOM Manipulation",
    moduleOrder: 4,
    title: "Selecting Elements in the DOM",
    duration: 15,
    content: `<h2>Interacting with the Document Object Model</h2>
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
<p>Methods like <code>document.getElementById()</code> or <code>document.getElementsByClassName()</code> return live collections and are specific to single attributes.</p>`,
    questions: [
        {
            question: "Which method returns the first element matching a specified CSS selector?",
            options: ["document.getElementById", "document.querySelectorAll", "document.querySelector", "document.getElementsByTagName"],
            correct: 2,
            explanation: "document.querySelector() scans the DOM and returns the first element that satisfies the CSS selector query."
        },
        {
            question: "What does document.querySelectorAll() return?",
            options: ["An array", "A live HTMLCollection", "A static NodeList", "A single DOM Node"],
            correct: 2,
            explanation: "It returns a static NodeList of all matching elements, which supports methods like forEach."
        },
        {
            question: "How do you select an element with the ID 'header' using querySelector?",
            options: ["document.querySelector('.header')", "document.querySelector('header')", "document.querySelector('#header')", "document.querySelector('@header')"],
            correct: 2,
            explanation: "IDs in CSS selectors are prefixed with a hash mark (#)."
        },
        {
            question: "Is a NodeList a real JavaScript Array?",
            options: ["Yes, it has all Array methods.", "No, it is a separate collection, though it has forEach.", "Yes, but only in Google Chrome.", "No, it is an Object with no helper methods."],
            correct: 1,
            explanation: "NodeLists are array-like lists, but they lack methods like map or filter, requiring conversion to an array to use them."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 4: DOM Manipulation",
    moduleOrder: 4,
    title: "Modifying Elements & Attributes",
    duration: 15,
    content: `<h2>Updating Content and Styling</h2>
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
<p>Use <code>getAttribute()</code>, <code>setAttribute()</code>, and <code>removeAttribute()</code> to update properties on the tag.</p>`,
    questions: [
        {
            question: "Which property is the safest way to update plain text content without risking XSS injections?",
            options: ["innerHTML", "textContent", "innerText", "value"],
            correct: 1,
            explanation: "textContent treats text as plain data, auto-escaping any HTML entities to prevent malicious scripts from running."
        },
        {
            question: "How do you add a class named 'active' to a selected element 'btn'?",
            options: ["btn.class = 'active'", "btn.classList.add('active')", "btn.addClass('active')", "btn.className += 'active'"],
            correct: 1,
            explanation: "btn.classList.add() is the standard and cleanest API to append a class to an element's class list."
        },
        {
            question: "Which method is used to dynamically update an attribute like 'src' or 'href'?",
            options: ["btn.setAttribute()", "btn.changeAttribute()", "btn.style.src = ...", "btn.update()"],
            correct: 0,
            explanation: "setAttribute(name, value) assigns the value to the specified attribute, creating it if it doesn't exist."
        },
        {
            question: "What is classList.toggle() used for?",
            options: ["Adding a class to an element", "Removing a class from an element", "Adding a class if it is missing, or removing it if it is present", "Checking if a class exists on the element"],
            correct: 2,
            explanation: "toggle() switches the presence of a class: if it exists, it is removed; if it doesn't, it is added."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 4: DOM Manipulation",
    moduleOrder: 4,
    title: "Handling Events & Event Bubbling",
    duration: 15,
    content: `<h2>Interactive Web Events</h2>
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
<p>Use <code>event.preventDefault()</code> to cancel the default browser behavior, such as preventing a form from submitting and reloading the page.</p>`,
    questions: [
        {
            question: "What does event.preventDefault() do inside a submit event handler?",
            options: ["Cancels the event propagation", "Prevents the default browser form submission and page reload", "Deletes the form inputs", "Submits the data asynchronously automatically"],
            correct: 1,
            explanation: "preventDefault() blocks the default action associated with the event (e.g. form reload, link click navigation)."
        },
        {
            question: "What is event bubbling?",
            options: ["Events propagating from the target element upwards through its parents", "Events executing in alphabetical order", "Events triggering from document down to target", "A rendering bug in CSS transitions"],
            correct: 0,
            explanation: "Event bubbling refers to the sequence where an event bubble-upwards from the inner target to outer ancestors."
        },
        {
            question: "Which method stops an event from bubbling up the DOM tree?",
            options: ["event.preventDefault()", "event.stopPropagation()", "event.stop()", "event.cancel()"],
            correct: 1,
            explanation: "stopPropagation() stops the event from propagating further up the scope hierarchy."
        },
        {
            question: "How do you listen to a click event on an element?",
            options: ["el.onclickListener()", "el.addEventListener('click', handler)", "el.attachEvent('click')", "el.on('click', handler)"],
            correct: 1,
            explanation: "addEventListener('click', callback) is the standard method to handle browser events."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 4: DOM Manipulation",
    moduleOrder: 4,
    title: "Dynamic DOM Manipulation (Create/Delete Nodes)",
    duration: 15,
    content: `<h2>Dynamic Web Interfaces</h2>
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
<p>Modern JavaScript uses <code>element.remove()</code> to remove an element directly, or <code>parentElement.removeChild(childElement)</code> in legacy scripts.</p>`,
    questions: [
        {
            question: "Which method creates a new HTML element node in memory?",
            options: ["document.newElement()", "document.createElement()", "document.makeElement()", "document.initNode()"],
            correct: 1,
            explanation: "document.createElement(tagName) instantiates a new element node matching the specified tag."
        },
        {
            question: "How do you insert an element as the last child of a parent node?",
            options: ["parent.insert(child)", "parent.appendChild(child)", "parent.prepend(child)", "parent.push(child)"],
            correct: 1,
            explanation: "appendChild() adds the node to the end of the children list of the parent."
        },
        {
            question: "How do you remove a selected element 'el' from the document in modern browsers?",
            options: ["el.delete()", "el.remove()", "document.remove(el)", "el.parentNode.delete(el)"],
            correct: 1,
            explanation: "The modern .remove() method directly deletes the element from the DOM tree."
        },
        {
            question: "What is the difference between append() and appendChild()?",
            options: ["append() allows you to append multiple items and string text directly, whereas appendChild() only accepts a single Node object.", "append() is recursive; appendChild() is not.", "appendChild() returns a promise; append() is synchronous.", "There is no difference."],
            correct: 0,
            explanation: "append() is a modern utility that accepts both strings and multiple nodes, while appendChild() only accepts one Node."
        }
    ]
});

// Module 5: Async JavaScript
lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 5: Async JavaScript",
    moduleOrder: 5,
    title: "Callbacks & Async Code Flows",
    duration: 15,
    content: `<h2>Understanding Asynchronous JavaScript</h2>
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
<p>When multiple asynchronous actions depend on one another, callbacks can nest deeply inside other callbacks, making code hard to read and debug. This is colloquially known as "Callback Hell" or the "Pyramid of Doom."</p>`,
    questions: [
        {
            question: "What is a callback function?",
            options: ["A function that calls itself recursively", "A function passed as an argument to another function to be executed later", "A system function that handles background threads", "A method to cancel a promise"],
            correct: 1,
            explanation: "Callbacks are functions passed to other operations, designed to execute once that operation has completed."
        },
        {
            question: "Why is 'Callback Hell' problematic?",
            options: ["It slows down script compilation.", "It makes the call stack overflow.", "It makes code deeply nested, unreadable, and hard to maintain.", "It blocks the main UI thread."],
            correct: 2,
            explanation: "Deeply nested callbacks are complex to follow, debug, and error-handle correctly."
        },
        {
            question: "Is JavaScript inherently multi-threaded?",
            options: ["Yes, it runs on multiple CPU cores by default.", "No, it is single-threaded and executes one statement at a time.", "Only when running inside Node.js.", "Only when using asynchronous timers."],
            correct: 1,
            explanation: "JavaScript is single-threaded, executing script instructions sequentially on a single main thread/call-stack."
        },
        {
            question: "Which Web API function is commonly used to simulate asynchronous delay in JS?",
            options: ["setInterval", "sleep", "setTimeout", "delay"],
            correct: 2,
            explanation: "setTimeout executes a callback after a specified duration in milliseconds has elapsed."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 5: Async JavaScript",
    moduleOrder: 5,
    title: "Working with Promises",
    duration: 15,
    content: `<h2>Understanding Promises</h2>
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
</code></pre>`,
    questions: [
        {
            question: "What are the three possible states of a Promise?",
            options: ["Starting, Running, Finished", "Active, Idle, Complete", "Pending, Fulfilled, Rejected", "Init, Resolve, Reject"],
            correct: 2,
            explanation: "A Promise is pending initially, and eventually settles to either fulfilled (success) or rejected (failure)."
        },
        {
            question: "Which method is used to handle error rejection in a Promise chain?",
            options: ["then()", "catch()", "finally()", "reject()"],
            correct: 1,
            explanation: "catch() catches any rejection errors that propagate down the Promise chain."
        },
        {
            question: "What does Promise.all() do?",
            options: ["Runs all promises sequentially", "Returns a promise that resolves only after all input promises have resolved", "Rejects if any promise takes too long", "Converts all callbacks to promises"],
            correct: 1,
            explanation: "Promise.all() accepts an iterable of promises and resolves when all resolve, or rejects immediately if any reject."
        },
        {
            question: "Can a settled (fulfilled or rejected) promise change its state?",
            options: ["Yes, if you call resolve again.", "Yes, if an error is thrown.", "No, once settled it becomes immutable.", "Only in asynchronous intervals."],
            correct: 2,
            explanation: "Once a Promise is resolved or rejected, its state and value are fixed and cannot be changed."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 5: Async JavaScript",
    moduleOrder: 5,
    title: "Async/Await & Error Handling",
    duration: 15,
    content: `<h2>Syntax Sugar: Async & Await</h2>
<p>Introduced in ES2017, the <code>async</code> and <code>await</code> keywords make asynchronous code look and behave more like synchronous code, greatly improving readability.</p>
<h3>async</h3>
<p>Adding the <code>async</code> keyword before a function name ensures that the function always returns a Promise. If the function returns a non-promise value, JS automatically wraps it in a resolved Promise.</p>
<h3>await</h3>
<p>The <code>await</code> keyword can only be used inside <code>async</code> functions. It pauses execution of the async function until the awaited Promise resolves or rejects.</p>
<pre><code>async function getUserData() {
  try {
    const response = await fetch('/api/user');
    const data = await response.json();
    console.log(data);
  } catch (error) {
    console.error("An error occurred:", error);
  }
}
</code></pre>
<h3>Error Handling</h3>
<p>Instead of <code>.catch()</code>, you wrap your <code>await</code> code in standard <code>try...catch</code> blocks, just like in synchronous programming.</p>`,
    questions: [
        {
            question: "Where can the 'await' keyword be used in JavaScript?",
            options: ["In any function or global scope", "Only inside functions marked with 'async'", "Only in class constructors", "Inside any loop"],
            correct: 1,
            explanation: "await is syntax-restricted and can only be used inside functions declared with the async keyword (or as top-level await in modern modules)."
        },
        {
            question: "What does an 'async' function always return?",
            options: ["An object", "A promise", "undefined", "A generator"],
            correct: 1,
            explanation: "Async functions return a Promise by design. If you return a value, it is wrapped in a Promise."
        },
        {
            question: "How should you handle errors in code using async/await?",
            options: ["Using .catch() attached to the variable", "Using try...catch blocks around the code", "By checking if the result is null", "Errors are auto-ignored"],
            correct: 1,
            explanation: "Wrapping await operations in try...catch blocks allows you to catch and handle promise rejections naturally."
        },
        {
            question: "What happens to the execution of an async function when it hits an 'await' line?",
            options: ["It blocks the entire browser tab.", "It yields/pauses execution of that function until the promise settles.", "It runs the rest of the code in the function anyway.", "It throws an error."],
            correct: 1,
            explanation: "The function execution is paused at that line, allowing other scripts/events to run on the main thread until the promise settles."
        }
    ]
});

lessonsData.push({
    courseId: 1,
    moduleTitle: "Module 5: Async JavaScript",
    moduleOrder: 5,
    title: "Fetching Data via APIs",
    duration: 15,
    content: `<h2>Communicating with Servers</h2>
<p>Modern applications frequently request data from external APIs. The standard native API for doing this is the <code>Fetch API</code>.</p>
<h3>Basic Fetch Request</h3>
<p><code>fetch()</code> starts a network request and returns a Promise that resolves to a <code>Response</code> object.</p>
<pre><code>fetch('https://api.github.com/users/octocat')
  .then(response =&gt; {
    if (!response.ok) {
      throw new Error('Network response was not ok');
    }
    return response.json(); // returns a promise resolving to parsed body
  })
  .then(data =&gt; console.log(data))
  .catch(error =&gt; console.error(error));
</code></pre>
<h3>POST Request configuration</h3>
<p>To submit data, configure fetch with a method, headers, and body payload:</p>
<pre><code>fetch('/api/users', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ name: 'Bob' })
});
</code></pre>`,
    questions: [
        {
            question: "What does the fetch() method return?",
            options: ["A JSON object directly", "An XML string", "A Promise that resolves to a Response object", "A boolean status"],
            correct: 2,
            explanation: "fetch() returns a Promise. You need to call response.json() or response.text() to extract the payload."
        },
        {
            question: "How do you parse a JSON response payload in a fetch chain?",
            options: ["JSON.parse(response)", "response.json()", "response.body", "response.parse()"],
            correct: 1,
            explanation: "The response.json() method parses the stream body as JSON, returning a Promise that resolves to the result."
        },
        {
            question: "Does fetch() reject its promise if the server returns a 404 or 500 error code?",
            options: ["Yes, always.", "No, it resolves the promise normally, but the response.ok flag will be false.", "Only if the method is POST.", "Only in Firefox."],
            correct: 1,
            explanation: "fetch only rejects on actual network failures or blocked requests, not on HTTP status errors (like 404 or 500)."
        },
        {
            question: "Which header is used to declare that the request body is JSON?",
            options: ["Accept: text/html", "Content-Type: application/json", "Authorization: Bearer token", "Connection: keep-alive"],
            correct: 1,
            explanation: "Content-Type: application/json tells the backend API to parse the incoming body payload as JSON."
        }
    ]
});


// ==========================================
// COURSE 2: UX DESIGN PRINCIPLES
// ==========================================

// Module 1: Design Thinking
lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 1: Design Thinking",
    moduleOrder: 1,
    title: "Introduction to Design Thinking",
    duration: 15,
    content: `<h2>Understanding Design Thinking</h2>
<p>Design Thinking is a human-centered approach to innovation that integrates the needs of people, the possibilities of technology, and the requirements for business success.</p>
<h3>Five Stages of Design Thinking</h3>
<p>The process is iterative and non-linear, consisting of five core stages:</p>
<ol>
    <li><strong>Empathize:</strong> Research your users' needs to gain a deep understanding of their behaviors and challenges.</li>
    <li><strong>Define:</strong> State your users' needs and problems as a clear problem statement.</li>
    <li><strong>Ideate:</strong> Challenge assumptions and create ideas for innovative solutions.</li>
    <li><strong>Prototype:</strong> Start creating representations of your solutions.</li>
    <li><strong>Test:</strong> Try your solutions out with real users to get feedback.</li>
</ol>`,
    questions: [
        {
            question: "Which stage of design thinking focuses on understanding the users' frustrations and goals?",
            options: ["Define", "Empathize", "Ideate", "Prototype"],
            correct: 1,
            explanation: "Empathize is all about user research, interviews, and observations to build empathy for who you are designing for."
        },
        {
            question: "Is Design Thinking a linear process?",
            options: ["Yes, you must finish each step before moving to the next.", "No, it is iterative and you frequently loop back to earlier steps based on new insights.", "Only in small companies.", "No, it is done entirely in a single workshop."],
            correct: 1,
            explanation: "Design thinking is fluid. Test results often lead you back to redefining the problem or generating new ideas."
        },
        {
            question: "What is the primary goal of the 'Define' stage?",
            options: ["To sketch user interfaces", "To create a clear problem statement based on user needs", "To write frontend code", "To interview target customers"],
            correct: 1,
            explanation: "The Define stage aggregates research insights into a concise user-centric problem statement."
        },
        {
            question: "Who is at the center of the Design Thinking methodology?",
            options: ["The developers", "The corporate executives", "The users", "The designers"],
            correct: 2,
            explanation: "It is a human-centered design approach, placing the end-users' goals and experiences at the heart of the design loop."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 1: Design Thinking",
    moduleOrder: 1,
    title: "Empathizing with Users",
    duration: 15,
    content: `<h2>Building User Empathy</h2>
<p>Empathy is the foundational element of user-centered design. To create solutions that work, you must set aside your own assumptions and see the world through the users' eyes.</p>
<h3>Empathy Maps</h3>
<p>An empathy map is a collaborative tool used to articulate what a user says, thinks, does, and feels. It helps teams align on user perspectives and spot hidden gaps in research.</p>
<h3>User Personas</h3>
<p>Personas are semi-fictional representations of your ideal users based on real data and research. They include demographics, motivations, frustrations, and goals, keeping the team focused on real human needs throughout development.</p>`,
    questions: [
        {
            question: "What are the four quadrants of a standard Empathy Map?",
            options: ["Says, Thinks, Does, Feels", "Likes, Dislikes, Buys, Sells", "Looks, Acts, Speaks, Writes", "Wants, Needs, Fears, Hopes"],
            correct: 0,
            explanation: "Empathy maps capture what users Say, Think, Do, and Feel to organize qualitative research."
        },
        {
            question: "What is a user persona in UX Design?",
            options: ["A direct profile of one real client", "A semi-fictional archetype representing a key user segment based on research", "A list of target companies", "A system user account role"],
            correct: 1,
            explanation: "Personas represent aggregate characteristics of user groups synthesized from field research."
        },
        {
            question: "Why should designers avoid design assumptions?",
            options: ["Because they make projects take longer.", "Because designers are not the actual end-users.", "Because assumptions are illegal in design systems.", "Assumptions are fine; they speed up development."],
            correct: 1,
            explanation: "Designing based on assumptions rather than real user behavior often results in products that are frustrating or useless to the target market."
        },
        {
            question: "Which research method is best for building empathy directly?",
            options: ["Analyzing website log metrics", "Direct user interviews and observations", "Distributing generic survey links", "Reading competitor product descriptions"],
            correct: 1,
            explanation: "One-on-one sessions and contextual inquiries yield deeper emotional insights than cold statistics."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 1: Design Thinking",
    moduleOrder: 1,
    title: "Defining Problem Statements",
    duration: 15,
    content: `<h2>Crafting actionable problem statements</h2>
<p>The defining phase is where you synthesize user insights to form a meaningful, human-centered statement of the problem to solve.</p>
<h3>POV (Point of View) Statements</h3>
<p>A good problem statement should be framed using the POV formula:
<code>[User] needs [Need] because [Insight]</code>.</p>
<p>Example: "A busy working parent (User) needs to access healthy dinner recipes quickly (Need) because they want to spend more quality time with their kids instead of cooking all evening (Insight)."</p>
<h3>'How Might We' (HMW) Questions</h3>
<p>Once you define the problem, reframe it into open-ended questions beginning with "How Might We". These act as launching pads for ideation brainstorms.</p>`,
    questions: [
        {
            question: "What is the primary formula for a Point of View (POV) statement?",
            options: ["User needs [Need] because [Insight]", "System allows [Action] with [Result]", "Company sells [Product] to [Segment]", "Designer creates [Mockup] using [Tool]"],
            correct: 0,
            explanation: "POV statements connect a user group, their specific need, and a deep emotional insight."
        },
        {
            question: "What does 'HMW' stand for in Design Thinking?",
            options: ["How Many Ways", "How Might We", "How Much Work", "Help Me Write"],
            correct: 1,
            explanation: "How Might We is a creative query technique used to brainstorm solutions to defined problems."
        },
        {
            question: "A good problem statement should be focused on:",
            options: ["The business profit targets", "The technical stack details", "The human users and their needs", "The specific UI layout shapes"],
            correct: 2,
            explanation: "Problem statements must remain user-centric, framing the issue through human experience rather than business metrics."
        },
        {
            question: "Why should problem statements avoid mentioning specific solutions?",
            options: ["To prevent narrowing the scope of brainstorming too early", "To avoid developer confusion", "Because solutions are defined in the code", "To make the statement look shorter"],
            correct: 0,
            explanation: "Focusing on solutions prematurely restricts ideation. Keep the statement focused on the core challenge."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 1: Design Thinking",
    moduleOrder: 1,
    title: "Ideation & Crazy Eights",
    duration: 15,
    content: `<h2>Generating Ideas</h2>
<p>Ideation is the stage where you generate as many ideas as possible. The rule of thumb here is: <strong>quantity over quality</strong>. Refinement happens later.</p>
<h3>Crazy Eights</h3>
<p>Crazy Eights is a fast-paced sketching exercise designed to challenge assumptions and push past the first, most obvious ideas.</p>
<p>Each designer folds a piece of paper into eight panels. A timer is set for 8 minutes, and everyone must sketch one distinct layout/solution idea per panel (1 minute per sketch). This constraints forces quick thinking and unlocks creative patterns.</p>`,
    questions: [
        {
            question: "What is the core rule of the initial ideation phase?",
            options: ["Focus strictly on feasible ideas", "Write detailed code logic", "Prioritize quantity of ideas over quality", "Keep layouts pixel-perfect"],
            correct: 2,
            explanation: "Ideation is about casting a wide net. Sifting and critique are deferred to later reviews."
        },
        {
            question: "What is the time constraint for the Crazy Eights exercise?",
            options: ["8 hours", "8 minutes (1 minute per sketch)", "8 days", "8 seconds"],
            correct: 1,
            explanation: "Crazy Eights is a rapid-fire technique requiring 8 sketches in 8 minutes."
        },
        {
            question: "How is a Crazy Eights sheet physically prepared?",
            options: ["Cut into 8 individual cards", "Folded into 8 panels", "Colored with 8 pencils", "Stapled to 8 boards"],
            correct: 1,
            explanation: "Folding a single sheet of paper into eight sections organizes the workspace for the fast sketches."
        },
        {
            question: "What is a major benefit of the Crazy Eights exercise?",
            options: ["It produces final high-fidelity assets.", "It forces designers to move past their first, obvious ideas.", "It generates clean CSS stylesheets.", "It serves as a developer contract."],
            correct: 1,
            explanation: "The fast pace blocks self-censorship, forcing designers to think of novel variations of their ideas."
        }
    ]
});

// Module 2: User Research
lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 2: User Research",
    moduleOrder: 2,
    title: "Qualitative vs Quantitative Methods",
    duration: 15,
    content: `<h2>Understanding UX Research</h2>
<p>User research helps designers make data-driven decisions instead of relying on opinions. Research methods are split into Qualitative and Quantitative.</p>
<h3>Qualitative Research (The 'Why')</h3>
<p>Deals with observing user behaviors, thoughts, and frustrations. It relies on direct feedback and observations. Examples: User interviews, focus groups, and usability studies. It explains <strong>why</strong> users behave the way they do.</p>
<h3>Quantitative Research (The 'What')</h3>
<p>Deals with numbers, metrics, and structured datasets. Examples: Analytics data, heatmaps, A/B tests, and surveys with rating scales. It answers <strong>what</strong> users are doing, at what volume, and where they drop off.</p>`,
    questions: [
        {
            question: "Which research type answers the 'why' behind user behavior?",
            options: ["Quantitative", "Qualitative", "A/B Testing", "Analytics"],
            correct: 1,
            explanation: "Qualitative research studies subjective experiences, motivations, and pain points."
        },
        {
            question: "Which of the following is a quantitative research method?",
            options: ["One-on-one user interview", "Analyzing click heatmaps and page metrics", "Affinity mapping session", "Cognitive walkthrough"],
            correct: 1,
            explanation: "Click heatmaps and page metrics provide numerical statistics, which is quantitative."
        },
        {
            question: "Why should a UX designer use BOTH research types?",
            options: ["To look more professional", "Quantitative shows what is happening; qualitative explains why it is happening.", "It is required by WCAG guidelines.", "One is done by designers, the other by programmers."],
            correct: 1,
            explanation: "Combining stats with human stories gives a complete view of the product's UX health."
        },
        {
            question: "What does A/B testing compare?",
            options: ["Two designs to see which performs better based on metrics", "A designer's work vs a programmer's code", "The cost of building two different features", "Two target user personas"],
            correct: 0,
            explanation: "A/B testing serves version A to half the users and version B to the other half, measuring conversions."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 2: User Research",
    moduleOrder: 2,
    title: "Designing Effective Surveys & Interviews",
    duration: 15,
    content: `<h2>Designing Surveys & Conducting Interviews</h2>
<p>Gathering high-quality user feedback requires careful preparation to prevent introducing bias.</p>
<h3>Effective User Interviews</h3>
<ul>
    <li><strong>Ask open-ended questions:</strong> Avoid questions that can be answered with a simple 'yes' or 'no'. Use "Tell me about..." or "How do you..."</li>
    <li><strong>Avoid leading questions:</strong> Instead of "Why do you love this feature?", ask "What is your experience using this feature?"</li>
    <li><strong>Embrace silence:</strong> Give the interviewee space to speak and elaborate.</li>
</ul>
<h3>Survey Design</h3>
<p>Keep surveys short, target specific user groups, and mix multiple-choice rating scales (quantitative) with a few text input fields (qualitative).</p>`,
    questions: [
        {
            question: "Which of the following is an open-ended question?",
            options: ["Do you like our app?", "Is the menu easy to find?", "Tell me about a time you struggled to complete a purchase online.", "Would you recommend this to a friend?"],
            correct: 2,
            explanation: "Asking a user to describe a specific memory prompts detailed storytelling rather than a binary yes/no reply."
        },
        {
            question: "What is a leading question in research?",
            options: ["A question that guides the interviewee toward a specific answer", "The first question in a survey", "A question asked by the lead designer", "An open-ended prompt"],
            correct: 0,
            explanation: "Leading questions contaminate research by suggesting a preferred or expected answer."
        },
        {
            question: "Why is it important to test survey questions before sending them out?",
            options: ["To ensure the layout looks attractive", "To check for confusing language or biased questions", "To start gathering response data", "Surveys don't need testing."],
            correct: 1,
            explanation: "Pre-testing prevents publishing confusing or double-barreled questions that could spoil your data."
        },
        {
            question: "What is a best practice when an interviewee falls silent?",
            options: ["Immediately ask the next question", "Answer the question for them", "Wait patiently and allow them to gather their thoughts", "End the interview session"],
            correct: 2,
            explanation: "Silences often precede the most insightful reflections; interrupting them can cost valuable feedback."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 2: User Research",
    moduleOrder: 2,
    title: "Conducting Usability Testing",
    duration: 15,
    content: `<h2>Testing Layout Usability</h2>
<p>Usability testing is the process of evaluating a product by testing it with representative users.</p>
<h3>Key Principles</h3>
<ul>
    <li><strong>Test tasks, not features:</strong> Give users a realistic goal (e.g. "Find a laptop under $800 and add it to your cart") rather than telling them what buttons to click.</li>
    <li><strong>Think-aloud protocol:</strong> Ask users to speak their thoughts, actions, and feelings out loud as they complete the tasks.</li>
    <li><strong>Observe friction:</strong> Watch where users hesitate, click the wrong link, or express frustration. What they do is often more telling than what they say.</li>
</ul>`,
    questions: [
        {
            question: "What is the 'think-aloud' protocol in usability testing?",
            options: ["The designer explaining how the app works out loud", "The user vocalizing their thought process as they perform tasks", "The team reading test scripts together", "A method for checking browser accessibility"],
            correct: 1,
            explanation: "Vocalizing thoughts helps the tester understand the user's mental model and frustrations."
        },
        {
            question: "How should tasks be presented to usability test participants?",
            options: ["Step-by-step instructions of what buttons to click", "Goal-oriented scenarios (e.g. 'Purchase a flight to Boston')", "By showing them code examples", "Letting them browse without any goal"],
            correct: 1,
            explanation: "Scenario-based tasks mimic real-world usage, revealing whether the navigation is intuitive."
        },
        {
            question: "What is the role of the moderator in a usability test?",
            options: ["To defend the design decisions", "To guide, observe, and avoid helping the user overcome friction", "To write frontend code", "To grade the user's performance"],
            correct: 1,
            explanation: "Helping the user bypass obstacles defeats the test; the moderator must observe raw difficulties."
        },
        {
            question: "According to research, how many users are usually enough to find 85% of usability issues?",
            options: ["50-100", "5", "500", "1"],
            correct: 1,
            explanation: "Jakob Nielsen's research shows that testing with just 5 users exposes the vast majority of usability flaws."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 2: User Research",
    moduleOrder: 2,
    title: "Affinity Mapping & Synthesis",
    duration: 15,
    content: `<h2>Synthesizing Research Findings</h2>
<p>After research, you are left with transcripts, survey results, and notes. The next step is synthesizing this data to uncover actionable insights.</p>
<h3>Affinity Mapping</h3>
<p>Affinity mapping is a collaborative process where the team writes down research observations on sticky notes and groups them based on natural relationships.
This categorizes feedback and helps identify major pain points and design opportunities.</p>
<h3>From Findings to Insights</h3>
<p>Grouping cards reveals trends. The team can translate these categories into core insights and feature recommendations.</p>`,
    questions: [
        {
            question: "What is an Affinity Map used for?",
            options: ["Designing color palettes", "Grouping and categorizing qualitative research notes to identify patterns", "Calculating project budgets", "Creating database relational links"],
            correct: 1,
            explanation: "Affinity mapping organizes raw research observations into clustered groups of shared topics."
        },
        {
            question: "What physical or digital medium is most associated with affinity mapping?",
            options: ["Spreadsheet cells", "Sticky notes", "Markdown documents", "Video clips"],
            correct: 1,
            explanation: "Sticky notes (digital or physical) are easily rearranged, making them perfect for clustering."
        },
        {
            question: "Why is synthesis important in the design loop?",
            options: ["It generates raw data.", "It translates raw observations into patterns and actionable design directions.", "It formats code stylesheets.", "It serves as user-facing documentation."],
            correct: 1,
            explanation: "Without synthesis, you have raw data but no cohesive story about what needs changing."
        },
        {
            question: "Who should participate in synthesis sessions?",
            options: ["Only the user research lead", "The cross-functional product team (designers, developers, PMs)", "Only the database architect", "The end-users themselves"],
            correct: 1,
            explanation: "Involving developers and PMs early helps build a shared understanding of user issues."
        }
    ]
});

// Module 3: Wireframing
lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 3: Wireframing",
    moduleOrder: 3,
    title: "Low-Fidelity Sketching",
    duration: 15,
    content: `<h2>Drafting Low-Fidelity Layouts</h2>
<p>Wireframing is the skeleton of a design. It focuses on structure, layout, and content placement without the distraction of colors, fonts, or images.</p>
<h3>Why Low-Fidelity?</h3>
<p>Low-fidelity sketching (often on paper or whiteboards) is cheap, fast, and easy to change. Because they look temporary, stakeholders are more willing to give honest feedback on structural concepts, rather than minor details.</p>
<h3>Best Practices</h3>
<ul>
    <li>Use placeholders like boxes with an 'X' to represent images.</li>
    <li>Use placeholder lines or 'Lorem Ipsum' text for copy.</li>
    <li>Focus on layout flow and visual hierarchy.</li>
</ul>`,
    questions: [
        {
            question: "What is the primary focus of wireframing?",
            options: ["Choosing brand colors", "Defining page layout, structure, and content hierarchy", "Writing frontend code", "Detailing animation transitions"],
            correct: 1,
            explanation: "Wireframes map out content blocks and navigation flows before applying visual treatments."
        },
        {
            question: "Why is sketching on paper useful early in design?",
            options: ["It produces final art assets.", "It is cheap, rapid, and encourages structural feedback instead of detail critique.", "It is easier to program from.", "It ensures WCAG compliance automatically."],
            correct: 1,
            explanation: "Paper sketches prevent getting bogged down in pixels, keeping focus on layout ideas."
        },
        {
            question: "How are images represented in a standard low-fidelity wireframe?",
            options: ["Detailed high-resolution stock photos", "Colored shapes", "Boxes containing an 'X'", "Blank space only"],
            correct: 2,
            explanation: "A box with a diagonal 'X' is the universal design pattern for an image placeholder."
        },
        {
            question: "Should you use final typography in low-fidelity wireframes?",
            options: ["Yes, to show the brand styling.", "No, use simple generic block text to avoid stylistic distractions.", "Only in dark mode designs.", "Only for the main page header."],
            correct: 1,
            explanation: "Generic text or lines keeps stakeholder reviews centered on structural architecture."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 3: Wireframing",
    moduleOrder: 3,
    title: "Information Architecture & Sitemaps",
    duration: 15,
    content: `<h2>Organizing Content: Information Architecture</h2>
<p>Information Architecture (IA) is the practice of deciding how to arrange the parts of something to make it understandable.</p>
<h3>Sitemaps</h3>
<p>A sitemap is a visual diagram showing the hierarchical structure of a website or application. It outlines the relationship between pages (e.g. parent, child, sibling pages) and maps out the navigation paths users can take.</p>
<h3>Card Sorting</h3>
<p>Card sorting is a research technique used to design or evaluate the information architecture of a site. Users group labels into categories that make logical sense to them, helping you design intuitive menus.</p>`,
    questions: [
        {
            question: "What is Information Architecture (IA)?",
            options: ["The hardware structure of servers", "The structural organization and classification of content to support usability", "The code architecture of React apps", "The choice of design fonts and spacing"],
            correct: 1,
            explanation: "IA focuses on structuring content logically so users can navigate and locate information easily."
        },
        {
            question: "What does a sitemap diagram visualize?",
            options: ["User interface color palettes", "The folder structure of backend code", "The hierarchical relationship and flow between app pages", "The database table keys"],
            correct: 2,
            explanation: "Sitemaps illustrate the page structure, menu levels, and navigation paths of a platform."
        },
        {
            question: "What is the card sorting method used for?",
            options: ["Testing website load speeds", "Helping design intuitive content categorization based on user input", "Arranging database schemas", "Calculating subscription fees"],
            correct: 1,
            explanation: "Card sorting lets users organize labels, showing how they group concepts in their minds."
        },
        {
            question: "Which of the following is a primary benefit of good IA?",
            options: ["Faster API response rates", "Users finding what they need with minimal cognitive effort", "Fewer CSS code bugs", "Higher graphic resolution"],
            correct: 1,
            explanation: "When information is structured logically, users don't have to search or guess where menus lead."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 3: Wireframing",
    moduleOrder: 3,
    title: "Visual Hierarchy & Gestalt Principles",
    duration: 15,
    content: `<h2>Directing User Attention</h2>
<p>Visual hierarchy refers to the arrangement or presentation of elements in a way that implies importance. Good hierarchy guides the user's eye to the most critical actions first.</p>
<h3>Gestalt Principles</h3>
<p>Originating from psychology, these principles describe how humans naturally group visual elements to make sense of the world:</p>
<ul>
    <li><strong>Proximity:</strong> Elements close to each other are perceived as a group.</li>
    <li><strong>Similarity:</strong> Elements sharing visual traits (color, shape) are grouped together.</li>
    <li><strong>Common Region:</strong> Elements enclosed within a border or background are seen as related.</li>
    <li><strong>Continuity:</strong> The eye is drawn to follow paths and lines.</li>
</ul>`,
    questions: [
        {
            question: "Which Gestalt principle states that objects close to each other are perceived as sharing a relation?",
            options: ["Similarity", "Proximity", "Closure", "Common Fate"],
            correct: 1,
            explanation: "Proximity means spatial closeness signals functional relationship to the brain."
        },
        {
            question: "How can a designer create visual hierarchy on a page?",
            options: ["Making all elements the exact same size", "Varying scale, weight, color, and spacing to emphasize key elements", "Using as many different fonts as possible", "Placing all content in the center"],
            correct: 1,
            explanation: "Contrasting size, weight, and color lets you establish a clear reading order for the eye."
        },
        {
            question: "Which principle is utilized when placing card items within borders?",
            options: ["Proximity", "Similarity", "Common Region", "Symmetry"],
            correct: 2,
            explanation: "Enclosing elements within a card container sets a clear boundary, grouping them visually."
        },
        {
            question: "What is the primary action on a landing page called in UX?",
            options: ["The Header Option", "The Call to Action (CTA)", "The Anchor Link", "The Secondary Action"],
            correct: 1,
            explanation: "The CTA is the main action you want users to take (e.g. 'Sign Up', 'Buy Now')."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 3: Wireframing",
    moduleOrder: 3,
    title: "Consistency & Design Patterns",
    duration: 15,
    content: `<h2>Designing with Consistency</h2>
<p>Consistency reduces cognitive load. If similar actions behave differently in different parts of your application, users will feel confused and frustrated.</p>
<h3>Design Systems</h3>
<p>A design system is a collection of reusable components, guided by clear standards, that can be assembled to build any number of applications.</p>
<h3>Design Patterns</h3>
<p>Design patterns are standardized solutions to common problems. Examples include search bars in headers, profile icons in top-right corners, and shopping carts. Breaking these patterns requires strong reasons, as users rely on them to navigate familiar interfaces.</p>`,
    questions: [
        {
            question: "Why are design patterns like placing the search bar in the header useful?",
            options: ["They are legally mandated.", "They leverage existing user habits from other websites, reducing learning time.", "They require less code.", "They are recommended by search engines."],
            correct: 1,
            explanation: "Familiar layouts allow users to navigate immediately without having to figure out a new interface."
        },
        {
            question: "What is a major advantage of using a Design System?",
            options: ["It removes the need for web hosting.", "It ensures visual consistency and speeds up development via reusable blocks.", "It guarantees zero server bugs.", "It replaces the need for javascript coding."],
            correct: 1,
            explanation: "Design systems align design and engineering teams on standard components and tokens."
        },
        {
            question: "What is cognitive load?",
            options: ["The processing power of a backend database", "The amount of mental effort required by a user to complete a task", "The weight of asset images on page speed", "The number of users active on a server"],
            correct: 1,
            explanation: "High cognitive load causes user fatigue and errors; clean layouts minimize this friction."
        },
        {
            question: "Which type of consistency refers to styling similarities within the same app?",
            options: ["External consistency", "Internal consistency", "Relational consistency", "Layout consistency"],
            correct: 1,
            explanation: "Internal consistency ensures buttons, input fields, and alerts look and behave identical across all pages of a single product."
        }
    ]
});

// Module 4: Prototyping
lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 4: Prototyping",
    moduleOrder: 4,
    title: "High-Fidelity & Interactive Prototypes",
    duration: 15,
    content: `<h2>Interactive Prototypes</h2>
<p>Interactive prototyping bridges the gap between static design specs and functional software. It simulates the real app experience for testing.</p>
<h3>High-Fidelity</h3>
<p>High-fidelity prototypes feature actual colors, real typography, branding, and imagery. They look and feel like a finished product, allowing for highly accurate user feedback during testing.</p>
<h3>Transitions & Micro-interactions</h3>
<p>Adding motion (like slide-out menus or hover state changes) helps users understand state transitions and provides satisfying feedback, making the app feel premium.</p>`,
    questions: [
        {
            question: "What characterizes a high-fidelity prototype?",
            options: ["Black and white layouts with placeholder boxes", "Interactive components featuring real branding, colors, and final copy", "The production database schema", "The raw javascript source code files"],
            correct: 1,
            explanation: "High-fidelity mockups closely match the visual appearance of the final built product."
        },
        {
            question: "What is a micro-interaction?",
            options: ["A database transaction query", "A small visual feedback event, like a button changing color on hover", "A short team meeting", "A user interview script"],
            correct: 1,
            explanation: "Micro-interactions provide feedback on minor actions, acknowledging user inputs gracefully."
        },
        {
            question: "Why are interactive prototypes valuable for user testing?",
            options: ["They validate backend API speeds.", "They allow users to interact with mock flows as if the app was fully functional, revealing logic issues.", "They are cheaper to build than paper wireframes.", "They replace the production environment."],
            correct: 1,
            explanation: "Testing clickable mockups exposes navigation issues before developers write a line of code."
        },
        {
            question: "Which tool is commonly used to create interactive UX prototypes?",
            options: ["VS Code", "Figma", "Docker", "MySQL WorkBench"],
            correct: 1,
            explanation: "Figma is a industry-standard application for UI design and interactive prototyping."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 4: Prototyping",
    moduleOrder: 4,
    title: "Usability Iteration & Feedback",
    duration: 15,
    content: `<h2>Iterative Design Loops</h2>
<p>Designing is a cycle of drafting, testing, learning, and refining. Iteration is where real usability improvements happen.</p>
<h3>Analyzing Test Feedback</h3>
<p>After testing, group the issues users faced and prioritize them based on severity:</p>
<ul>
    <li><strong>Critical:</strong> Blocks task completion (e.g. broken checkout flow).</li>
    <li><strong>Major:</strong> Causes high frustration but has a workaround.</li>
    <li><strong>Minor:</strong> Aesthetic feedback or small inconveniences.</li>
</ul>
<p>Address critical blocks first before refining smaller details.</p>`,
    questions: [
        {
            question: "What is iterative design?",
            options: ["Designing once and handing off to developers", "A repetitive cycle of designing, testing, and refining based on user feedback", "Creating multiple identical layouts", "Formatting code structures"],
            correct: 1,
            explanation: "Iterative design continually refines the product based on feedback loops."
        },
        {
            question: "How should usability feedback issues be prioritized?",
            options: ["By how easy they are to fix", "By the severity of their impact on user task completion", "By which team member reported them", "Randomly"],
            correct: 1,
            explanation: "Fixing critical blockers that stop users from completing goals takes precedence over cosmetics."
        },
        {
            question: "What defines a 'critical' usability issue?",
            options: ["A spelling error in a label", "An issue that completely blocks a user from completing their target task", "A button that is slightly off-center", "A font style that is hard to read"],
            correct: 1,
            explanation: "Critical issues are blocking defects (e.g., cannot find or submit the submit button)."
        },
        {
            question: "What is the best source of insights for your next design iteration?",
            options: ["Competitor site designs only", "Direct user behavior and feedback gathered during testing", "The developer team's preferences", "The CEO's suggestions"],
            correct: 1,
            explanation: "Observing real struggles during usability testing provides the most reliable directions for updates."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 4: Prototyping",
    moduleOrder: 4,
    title: "Designing for Accessibility (WCAG)",
    duration: 15,
    content: `<h2>Accessibility in UX Design</h2>
<p>Accessibility (a11y) ensures that digital products are usable by everyone, including people with visual, motor, auditory, or cognitive disabilities.</p>
<h3>WCAG Guidelines</h3>
<p>The Web Content Accessibility Guidelines (WCAG) outline standards for digital accessibility, based on four principles (POUR):</p>
<ul>
    <li><strong>Perceivable:</strong> Users must be able to perceive information (e.g. text contrast, alt text).</li>
    <li><strong>Operable:</strong> Interfaces must be operable (e.g. keyboard navigation, sufficient time).</li>
    <li><strong>Understandable:</strong> Content and operations must be easy to understand.</li>
    <li><strong>Robust:</strong> Content must be compatible with assistive technologies (like screen readers).</li>
</ul>`,
    questions: [
        {
            question: "What does 'POUR' stand for in accessibility guidelines?",
            options: ["Practical, Organized, Usable, Read", "Perceivable, Operable, Understandable, Robust", "Page, Object, User, Resource", "Primary, Outline, Utility, Reset"],
            correct: 1,
            explanation: "POUR outlines the four pillars of accessibility guidelines under the WCAG standard."
        },
        {
            question: "What is a key practice for visual accessibility?",
            options: ["Using light gray text on white backgrounds", "Ensuring sufficient color contrast between text and background", "Avoiding images altogether", "Using tiny font sizes"],
            correct: 1,
            explanation: "A minimum contrast ratio of 4.5:1 is required for normal text under WCAG AA standards."
        },
        {
            question: "Why are alternative text (alt text) tags important on images?",
            options: ["They make images load faster.", "They allow screen readers to describe images to visually impaired users.", "They are required by database indexes.", "They style the image borders."],
            correct: 1,
            explanation: "Alt text describes image content to users who rely on assistive screen reader programs."
        },
        {
            question: "Which user group is helped by design accessibility improvements?",
            options: ["Only users with permanent medical disabilities", "Everyone, including users in bright sunlight or with temporary injuries", "Only software engineers", "Only database administrators"],
            correct: 1,
            explanation: "Accessible design benefits all users, providing curb-cut effects in digital spaces."
        }
    ]
});

lessonsData.push({
    courseId: 2,
    moduleTitle: "Module 4: Prototyping",
    moduleOrder: 4,
    title: "Developer Handoff & Specs",
    duration: 15,
    content: `<h2>Aligning Design and Engineering</h2>
<p>Developer handoff is the phase where designs are shared with development teams to start coding.</p>
<h3>Handoff Assets</h3>
<p>A successful handoff includes:
<ul>
    <li>High-fidelity mockups with access to design inspection properties (inspect mode).</li>
    <li>User flow diagrams outlining edge cases (e.g. error states, loading animations).</li>
    <li>Interactive prototypes illustrating dynamic animations.</li>
    <li>Design system tokens (colors, margins, font sizes) documented clearly.</li>
</ul></p>`,
    questions: [
        {
            question: "What is the primary goal of the Developer Handoff phase?",
            options: ["To sell products to users", "To deliver all specs, layouts, and assets clearly to engineers", "To draft new sitemaps", "To host a database migration"],
            correct: 1,
            explanation: "Handoff ensures that the engineering team understands the visual layout and interaction requirements."
        },
        {
            question: "What are design tokens?",
            options: ["Virtual currencies used in design apps", "Core styling variables (colors, spacing, fonts) stored in a reusable format", "HTML elements", "Security tokens for database logs"],
            correct: 1,
            explanation: "Design tokens are atomic variables (e.g. HSL values, margin pixels) that keep design and code in sync."
        },
        {
            question: "Why should designers document error and loading states?",
            options: ["To make files look larger", "Because developers need to build them, and leaving them out forces developer assumptions", "They don't need documenting.", "They are part of user personas."],
            correct: 1,
            explanation: "Documenting edge cases ensures developers don't have to guess or improvise state behaviors."
        },
        {
            question: "Which feature of Figma allows developers to inspect styles and dimensions?",
            options: ["Dev Mode / Inspect Tab", "Pen Tool", "Components Panel", "Auto Layout"],
            correct: 0,
            explanation: "Dev Mode provides developers with measurement guides and CSS/SVG codes for elements."
        }
    ]
});


// ==========================================
// COURSE 3: SQL & DATABASES
// ==========================================

// Module 1: Intro to SQL
lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 1: Intro to SQL",
    moduleOrder: 1,
    title: "Relational Databases & SQL Basics",
    duration: 15,
    content: `<h2>Understanding Relational Databases</h2>
<p>A relational database organizes data into tables with columns and rows. It uses SQL (Structured Query Language) to interact with this data.</p>
<h3>Tables, Columns, and Rows</h3>
<ul>
    <li><strong>Table:</strong> Represents a collection of related items (e.g. <code>users</code>).</li>
    <li><strong>Column:</strong> Represents a specific field or attribute (e.g. <code>email</code>).</li>
    <li><strong>Row:</strong> A single record in the table (e.g. a specific user's details).</li>
</ul>
<h3>Basic SQL syntax</h3>
<p>SQL queries are structured statements. The most fundamental statement is:
<pre><code>SELECT * FROM users;</code></pre>
This query retrieves all columns (<code>*</code>) from the <code>users</code> table.</p>`,
    questions: [
        {
            question: "What does SQL stand for?",
            options: ["Simple Query Language", "Structured Query Language", "Sequential Queue List", "Standard Quick Link"],
            correct: 1,
            explanation: "SQL is Structured Query Language, the standardized interface for relational database engines."
        },
        {
            question: "In a relational database, what is represented by a row?",
            options: ["An attribute field", "A database connection", "A single record of data", "An index configuration"],
            correct: 2,
            explanation: "Rows represent individual entries or records containing values for each table column."
        },
        {
            question: "What is the purpose of the asterisk (*) symbol in a SELECT query?",
            options: ["To filter records containing null", "To retrieve all columns from the table", "To perform mathematical multiplication", "To sort the query results"],
            correct: 1,
            explanation: "The asterisk serves as a wildcard representing all columns defined in the target table."
        },
        {
            question: "Which command is used to read data from a table?",
            options: ["GET", "READ", "SELECT", "FETCH"],
            correct: 2,
            explanation: "SELECT is the SQL DML keyword used to query data from one or more database tables."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 1: Intro to SQL",
    moduleOrder: 1,
    title: "SELECT Statement & Filtering",
    duration: 15,
    content: `<h2>Querying & Filtering Tables</h2>
<p>Instead of fetching all data, you typically want to select specific columns and filter results based on certain conditions.</p>
<h3>Selecting Specific Columns</h3>
<p>To retrieve only the names and emails of users, specify the columns in the select statement:</p>
<pre><code>SELECT name, email FROM users;</code></pre>
<h3>Filtering with WHERE</h3>
<p>The <code>WHERE</code> clause is used to filter records. Only records that fulfill the condition are returned.</p>
<pre><code>SELECT * FROM courses WHERE category = 'Programming';</code></pre>
<p>Conditions can use standard comparison operators (<code>=</code>, <code>&gt;</code>, <code>&lt;</code>, <code>&gt;=</code>, <code>&lt;=</code>, <code>&lt;&gt;</code>).</p>`,
    questions: [
        {
            question: "Which clause is used to filter query results based on conditions?",
            options: ["FROM", "WHERE", "GROUP BY", "ORDER BY"],
            correct: 1,
            explanation: "The WHERE clause restricts rows returned by applying search conditions."
        },
        {
            question: "How do you select only the 'title' column from a 'courses' table?",
            options: ["GET title FROM courses;", "SELECT title FROM courses;", "SELECT * FROM courses.title;", "SELECT (title) FROM courses;"],
            correct: 1,
            explanation: "Listing the column name directly after SELECT limits the output to that field."
        },
        {
            question: "Which SQL operator represents 'not equal to' in most SQL dialects?",
            options: ["!=", "<>", "Both != and <> are widely supported.", "not="],
            correct: 2,
            explanation: "While <> is the ANSI standard, != is supported by almost all major modern relational engines."
        },
        {
            question: "What is the return type of a SELECT query statement?",
            options: ["A JSON array string", "A table of rows and columns (result set)", "A single string value", "A boolean confirmation"],
            correct: 1,
            explanation: "SELECT queries yield a structured tabular result set reflecting matching schema fields."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 1: Intro to SQL",
    moduleOrder: 1,
    title: "Logical Operators & String Matching",
    duration: 15,
    content: `<h2>Complex Queries & Wildcards</h2>
<p>To query databases effectively, you can combine multiple filtering rules and look for text patterns.</p>
<h3>Logical Operators (AND, OR, NOT)</h3>
<p>You can combine conditions using:
<ul>
    <li><code>AND</code>: All conditions must be true.</li>
    <li><code>OR</code>: At least one condition must be true.</li>
    <li><code>NOT</code>: Inverts the condition.</li>
</ul></p>
<pre><code>SELECT * FROM courses 
WHERE category = 'Programming' AND duration_minutes &gt;= 300;
</code></pre>
<h3>Pattern Matching (LIKE)</h3>
<p>The <code>LIKE</code> operator is used inside the <code>WHERE</code> clause to search for patterns. The percent sign (<code>%</code>) acts as a wildcard representing zero, one, or multiple characters.</p>
<pre><code>-- Find names starting with 'A'
SELECT * FROM users WHERE name LIKE 'A%';
</code></pre>`,
    questions: [
        {
            question: "Which keyword combines two conditions requiring both to evaluate to true?",
            options: ["OR", "AND", "ADD", "UNION"],
            correct: 1,
            explanation: "AND returns rows only when all specified criteria are satisfied."
        },
        {
            question: "What does the SQL query SELECT * FROM users WHERE name LIKE '%son' do?",
            options: ["Finds names containing the letters 'son' anywhere", "Finds names that end exactly with 'son'", "Finds names starting with 'son'", "Finds names that do not contain 'son'"],
            correct: 1,
            explanation: "The % wildcard at the beginning matches any prefix, meaning the string must end with 'son'."
        },
        {
            question: "How does the OR operator behave in SQL?",
            options: ["It requires both conditions to be false.", "It requires all conditions to be true.", "It returns rows if any of the conditions are true.", "It returns rows only if exactly one condition is true."],
            correct: 2,
            explanation: "OR matches records where at least one condition is verified."
        },
        {
            question: "Which character is the standard multi-character wildcard for the LIKE operator?",
            options: ["*", "?", "%", "_"],
            correct: 2,
            explanation: "The percent sign (%) represents zero or more characters in standard SQL LIKE filters."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 1: Intro to SQL",
    moduleOrder: 1,
    title: "Sorting & Limiting Queries",
    duration: 15,
    content: `<h2>Ordering and Constraining Outputs</h2>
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
</code></pre>`,
    questions: [
        {
            question: "Which clause is used to sort query result records?",
            options: ["SORT BY", "ORDER BY", "GROUP BY", "ARRANGE"],
            correct: 1,
            explanation: "ORDER BY tells the database to sort the returned dataset rows based on values in specified columns."
        },
        {
            question: "What is the default sorting direction of ORDER BY?",
            options: ["Descending (DESC)", "Ascending (ASC)", "Alphabetical only", "Random order"],
            correct: 1,
            explanation: "By default, databases sort values in ascending (lowest to highest) order."
        },
        {
            question: "How do you limit the query output to exactly 10 rows?",
            options: ["LIMIT 10", "MAX 10", "COUNT 10", "TOP 10"],
            correct: 0,
            explanation: "The LIMIT clause restricts the maximum rows returned to the specified number."
        },
        {
            question: "What is the result of combining ORDER BY score DESC LIMIT 1?",
            options: ["The row with the lowest score", "The row with the highest score", "A random record", "An error"],
            correct: 1,
            explanation: "Sorting descending puts the highest score first, and LIMIT 1 isolates that single highest record."
        }
    ]
});

// Module 2: Joins & Relations
lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 2: Joins & Relations",
    moduleOrder: 2,
    title: "Relational Database Modeling",
    duration: 15,
    content: `<h2>Modeling Database Relationships</h2>
<p>To avoid repeating data, relational databases split information into separate tables. We connect these tables using relationships.</p>
<h3>Types of Relationships</h3>
<ul>
    <li><strong>One-to-One (1:1):</strong> Each record in Table A relates to exactly one record in Table B (e.g. <code>users</code> and <code>user_settings</code>).</li>
    <li><strong>One-to-Many (1:N):</strong> Each record in Table A can relate to multiple records in Table B (e.g. one <code>course</code> has many <code>lessons</code>).</li>
    <li><strong>Many-to-Many (N:M):</strong> Multiple records in Table A relate to multiple records in Table B. This is implemented using a **junction table** (e.g. <code>users</code> and <code>courses</code> are linked via a <code>enrollments</code> table).</li>
</ul>`,
    questions: [
        {
            question: "Which structure connects a many-to-many (N:M) relationship?",
            options: ["A foreign key in both tables pointing to each other", "A junction (or join) table containing references to both tables", "A primary key index", "An array column type"],
            correct: 1,
            explanation: "Junction tables break many-to-many relations into two one-to-many relations, tracking valid pairs."
        },
        {
            question: "What is a 1-to-N relationship?",
            options: ["A relationship where one record relates to many records in another table", "A relationship where each record matches exactly one other", "A database connection with multiple host servers", "A table containing only numerical records"],
            correct: 0,
            explanation: "One-to-many means a parent record can have multiple child records, but each child has only one parent."
        },
        {
            question: "Why do relational databases split data across tables instead of storing everything in one sheet?",
            options: ["To slow down table access", "To enforce structure, reduce data redundancy, and improve integrity", "To save screen space", "It is required by programming shells"],
            correct: 1,
            explanation: "Normalization splits data to avoid anomalies when updating records and ensure consistency."
        },
        {
            question: "Which of the following is a classic 1-to-N relationship example?",
            options: ["User to settings profile", "Course to lessons", "Students to classes", "Product to category (if multiple categories allowed)"],
            correct: 1,
            explanation: "A course contains multiple lessons, but each specific lesson belongs to exactly one course."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 2: Joins & Relations",
    moduleOrder: 2,
    title: "INNER JOIN syntax & use cases",
    duration: 15,
    content: `<h2>Querying Linked Tables</h2>
<p>To combine data from two or more tables based on a related column, we use the <code>JOIN</code> statement.</p>
<h3>INNER JOIN</h3>
<p>An <code>INNER JOIN</code> selects records that have matching values in both tables. If a row in Table A doesn't have a matching key in Table B, it is excluded from the results.</p>
<pre><code>SELECT lessons.title, modules.title
FROM lessons
INNER JOIN modules ON lessons.module_id = modules.id;
</code></pre>
<p>The <code>ON</code> keyword specifies the primary and foreign keys used to link the records.</p>`,
    questions: [
        {
            question: "What does an INNER JOIN return?",
            options: ["All rows from both tables regardless of matches", "Only rows that have matching values in both tables", "All rows from the left table and matching rows from the right", "An error if any row is missing a match"],
            correct: 1,
            explanation: "INNER JOIN returns only the intersection of records where the join condition evaluates to true."
        },
        {
            question: "What is the purpose of the ON keyword in a JOIN query?",
            options: ["It specifies the tables to load.", "It defines the match condition linking primary and foreign key columns.", "It sorts the joined results.", "It enables database caching."],
            correct: 1,
            explanation: "The ON clause tells the database engine which columns to match when merging table rows."
        },
        {
            question: "In the query: SELECT * FROM T1 INNER JOIN T2 ON T1.id = T2.t1_id. Which field represents the foreign key?",
            options: ["T1.id", "T2.t1_id", "Both are foreign keys.", "Neither, both are primary keys."],
            correct: 1,
            explanation: "T2.t1_id references the primary key id in T1, making T2.t1_id the foreign key."
        },
        {
            question: "Does the order of tables in an INNER JOIN query change the resulting matched rows?",
            options: ["Yes, completely different rows are returned.", "No, it yields the exact same matched logical records.", "Only in SQLite.", "Only if tables have sorting applied."],
            correct: 1,
            explanation: "Inner joins are commutative; switching the tables changes the column ordering in the output, but not the set of matched records."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 2: Joins & Relations",
    moduleOrder: 2,
    title: "LEFT/RIGHT/FULL JOIN syntax",
    duration: 15,
    content: `<h2>Understanding Outer Joins</h2>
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
</ul>`,
    questions: [
        {
            question: "What will the right-side columns contain in a LEFT JOIN query if no match is found?",
            options: ["An empty string", "0", "NULL", "The query crashes."],
            correct: 2,
            explanation: "If a left-row matches no right-row, the right columns are filled with SQL NULL values."
        },
        {
            question: "Which JOIN types are NOT natively supported in SQLite?",
            options: ["INNER JOIN and LEFT JOIN", "RIGHT JOIN and FULL OUTER JOIN", "CROSS JOIN", "All outer joins"],
            correct: 1,
            explanation: "SQLite lacks native engines for RIGHT JOIN and FULL OUTER JOIN, requiring UNION workarounds."
        },
        {
            question: "If you have 10 users, and only 3 have written notes, how many rows will: 'users LEFT JOIN notes' return (assuming 1 note per user)?",
            options: ["3 rows", "7 rows", "10 rows", "13 rows"],
            correct: 2,
            explanation: "LEFT JOIN preserves all 10 rows from the left (users) table, filling notes fields with NULL for the 7 users without notes."
        },
        {
            question: "Why is a LEFT JOIN preferred over an INNER JOIN when querying course completion statuses?",
            options: ["Because it is faster.", "To include students who have not completed any courses yet (returning NULL) instead of filtering them out.", "Because it forces index queries.", "Because it is more secure."],
            correct: 1,
            explanation: "Inner joining would omit any student with 0 completed courses. Left join ensures every student remains visible in the reports."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 2: Joins & Relations",
    moduleOrder: 2,
    title: "Combining Multiple Joins",
    duration: 15,
    content: `<h2>Complex Queries: Multi-table Joins</h2>
<p>Often, data is spread across three or more tables. You can chain multiple JOIN clauses in a single query to build complex datasets.</p>
<p>For example, to list the username, the course title they studied, and the specific lesson title they completed:</p>
<pre><code>SELECT users.name, courses.title, lessons.title
FROM progress
INNER JOIN users ON progress.user_id = users.id
INNER JOIN lessons ON progress.lesson_id = lessons.id
INNER JOIN modules ON lessons.module_id = modules.id
INNER JOIN courses ON modules.course_id = courses.id;
</code></pre>
<p>Each JOIN adds another table to the query context, letting you cross-reference primary and foreign keys sequentially.</p>`,
    questions: [
        {
            question: "How do you join three tables (A, B, and C) in a single query?",
            options: ["By nesting SELECT queries in variables", "By writing two consecutive JOIN clauses with respective ON criteria", "By listing tables comma-separated without ON keys", "SQL only supports joining two tables at a time."],
            correct: 1,
            explanation: "You can write as many JOIN statements as necessary, each specifying its own matching ON parameters."
        },
        {
            question: "What is a common performance risk of joining too many tables in one query?",
            options: ["The query returns duplicates automatically.", "It increases database CPU/memory consumption and query latency.", "It locks users out of the site.", "It corrupts the database schemas."],
            correct: 1,
            explanation: "Every join increases search complexity. Overuse without proper indexing slows down database queries."
        },
        {
            question: "In a query joining users, progress, and lessons, which table acts as the junction connecting users to lessons?",
            options: ["users", "lessons", "progress", "None, they connect directly."],
            correct: 2,
            explanation: "The progress table records progress for a specific user_id and lesson_id, serving as the link."
        },
        {
            question: "Can you mix INNER JOIN and LEFT JOIN in the same SQL statement?",
            options: ["No, it causes syntax errors.", "Yes, they can be combined sequentially.", "Only inside subqueries.", "Only if using aliases."],
            correct: 1,
            explanation: "Yes, you can mix join types depending on what data needs to be preserved or filtered."
        }
    ]
});

// Module 3: Aggregations
lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 3: Aggregations",
    moduleOrder: 3,
    title: "Aggregate Functions (COUNT, SUM, AVG)",
    duration: 15,
    content: `<h2>Summarizing Data</h2>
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
</code></pre>`,
    questions: [
        {
            question: "Which aggregate function calculates the total sum of a numeric column?",
            options: ["COUNT()", "SUM()", "ADD()", "TOTAL()"],
            correct: 1,
            explanation: "SUM() adds up all non-NULL values within the queried records."
        },
        {
            question: "What does COUNT(*) count?",
            options: ["Only columns containing numbers", "All rows matching the query criteria, including those with NULL values", "Only unique values", "The number of active users"],
            correct: 1,
            explanation: "COUNT(*) counts total matched rows, disregarding whether individual columns contain NULL."
        },
        {
            question: "How do you find the highest XP score in the users table?",
            options: ["SELECT MAX(xp) FROM users;", "SELECT TOP(xp) FROM users;", "SELECT HIGH(xp) FROM users;", "SELECT SUM(xp) FROM users;"],
            correct: 0,
            explanation: "MAX() scans the column and extracts the highest value."
        },
        {
            question: "Do aggregate functions like AVG() include NULL values in their calculation?",
            options: ["Yes, they treat NULL as 0.", "No, they ignore NULL values entirely, reducing the count divisor.", "Yes, they return NULL if any row is NULL.", "It depends on the table indexes."],
            correct: 1,
            explanation: "SQL aggregates discard NULL records, so AVG() divides the sum of non-NULLs by the count of non-NULLs."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 3: Aggregations",
    moduleOrder: 3,
    title: "Grouping Results with GROUP BY",
    duration: 15,
    content: `<h2>Grouping Data Rows</h2>
<p>The <code>GROUP BY</code> statement groups rows that have the same values into summary rows, like "find the number of courses in each category".</p>
<p>It is almost always used alongside aggregate functions (<code>COUNT</code>, <code>SUM</code>, <code>AVG</code>, etc.) to summarize subgroups.</p>
<pre><code>-- Count courses in each category
SELECT category, COUNT(*) 
FROM courses 
GROUP BY category;
</code></pre>
<p>Every column selected that is not wrapped in an aggregate function **must** be listed in the <code>GROUP BY</code> clause.</p>`,
    questions: [
        {
            question: "What is the primary purpose of the GROUP BY clause?",
            options: ["Sorting rows alphabetically", "Grouping rows sharing the same column value to perform aggregates on them", "Filtering rows based on strings", "Joining multiple tables"],
            correct: 1,
            explanation: "GROUP BY partitions rows into sub-collections, allowing aggregates to calculate values per group."
        },
        {
            question: "If a column is selected but NOT aggregated, where must it appear?",
            options: ["In the WHERE clause", "In the GROUP BY clause", "In the ORDER BY clause", "It cannot be selected."],
            correct: 1,
            explanation: "Standard SQL requires any unaggregated select column to be declared in the GROUP BY clause."
        },
        {
            question: "What is the output of grouping by a column that contains NULL values?",
            options: ["The query fails.", "NULL values are ignored completely.", "All rows with NULL are grouped together into a single group.", "NULL is treated as 0."],
            correct: 2,
            explanation: "NULL is treated as a valid grouping key, placing all NULL rows in one summary row."
        },
        {
            question: "Which query correctly counts users per level?",
            options: ["SELECT level, COUNT(*) FROM users GROUP BY level;", "SELECT level, SUM(*) FROM users;", "SELECT COUNT(level) FROM users;", "SELECT level FROM users GROUP BY xp;"],
            correct: 0,
            explanation: "Querying level and COUNT(*) grouped by level yields the correct breakdown of users per level."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 3: Aggregations",
    moduleOrder: 3,
    title: "Filtering Groups with HAVING",
    duration: 15,
    content: `<h2>Filtering Grouped Records</h2>
<p>A common mistake is trying to filter grouped results using the <code>WHERE</code> clause. However, <code>WHERE</code> cannot be used with aggregate functions because it filters before grouping occurs.</p>
<h3>The HAVING clause</h3>
<p>To filter groups based on aggregate conditions (e.g. "only show categories with more than 3 courses"), use the <code>HAVING</code> clause. It executes after groups are formed.</p>
<pre><code>SELECT category, COUNT(*) 
FROM courses 
GROUP BY category
HAVING COUNT(*) &gt; 3;
</code></pre>`,
    questions: [
        {
            question: "What is the key difference between WHERE and HAVING?",
            options: ["WHERE is faster than HAVING.", "WHERE filters rows before grouping; HAVING filters groups after GROUP BY is processed.", "HAVING only works on strings.", "WHERE only works in SELECT queries."],
            correct: 1,
            explanation: "WHERE filters raw inputs; HAVING filters aggregated groups."
        },
        {
            question: "Can you use aggregate functions like COUNT() in a WHERE clause?",
            options: ["Yes, always.", "No, it throws a syntax error because WHERE runs before aggregates are calculated.", "Only in subqueries.", "Only if using GROUP BY."],
            correct: 1,
            explanation: "WHERE cannot filter on aggregates. You must use HAVING for that."
        },
        {
            question: "Which clause ordering is correct in a SQL query?",
            options: ["SELECT -> GROUP BY -> WHERE -> HAVING", "SELECT -> WHERE -> GROUP BY -> HAVING", "SELECT -> HAVING -> WHERE -> GROUP BY", "SELECT -> GROUP BY -> HAVING -> WHERE"],
            correct: 1,
            explanation: "The standard clause execution order is SELECT FROM, followed by WHERE filters, then GROUP BY groups, and finally HAVING group filters."
        },
        {
            question: "What does the query: ... GROUP BY level HAVING AVG(xp) > 500 do?",
            options: ["Finds users with level > 500", "Filters out levels where the average XP of users is 500 or less", "Deletes users with low XP", "Updates user XP scores"],
            correct: 1,
            explanation: "It groups users by level, calculates the average XP per level, and displays only groups exceeding 500 average XP."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 3: Aggregations",
    moduleOrder: 3,
    title: "Aggregation with Joins",
    duration: 15,
    content: `<h2>Combining Joins and Summaries</h2>
<p>Combining joins with aggregate functions lets you compile statistics from multiple related tables. For example, calculating total XP earned by users enrolled in specific courses, or counting completed lessons per course.</p>
<p>To find the number of lessons inside each course:</p>
<pre><code>SELECT courses.title, COUNT(lessons.id) AS total_lessons
FROM courses
LEFT JOIN modules ON courses.id = modules.course_id
LEFT JOIN lessons ON modules.id = lessons.module_id
GROUP BY courses.id;
</code></pre>
<p>Using <code>LEFT JOIN</code> ensures that courses with 0 lessons are still listed with a count of 0, rather than being omitted entirely.</p>`,
    questions: [
        {
            question: "Why use LEFT JOIN instead of INNER JOIN when counting course lessons?",
            options: ["It runs faster on databases.", "To ensure courses with 0 lessons are still displayed in the list with a count of 0.", "To hide courses with no lessons.", "It is required for aggregates."],
            correct: 1,
            explanation: "Inner joining would omit courses with no lessons. Left join preserves the courses, yielding 0 in the count."
        },
        {
            question: "What does the 'AS' keyword do in: COUNT(lessons.id) AS total_lessons?",
            options: ["It performs a type coercion.", "It aliases/renames the result column in the output table.", "It creates a database index.", "It declares a variable."],
            correct: 1,
            explanation: "AS provides a clean alias name for columns in the returned query result table."
        },
        {
            question: "How do you calculate the total count of completed lessons per user?",
            options: ["SELECT user_id, COUNT(lesson_id) FROM progress GROUP BY user_id;", "SELECT user_id, SUM(lesson_id) FROM progress;", "SELECT COUNT(*) FROM progress;", "SELECT user_id FROM progress GROUP BY completed_at;"],
            correct: 0,
            explanation: "Grouping progress rows by user_id and counting the entries returns the totals per user."
        },
        {
            question: "What happens if you run an aggregate join query without a GROUP BY clause?",
            options: ["The query returns all rows normally.", "It collapses the entire dataset into a single row, often returning incorrect data for non-aggregated fields.", "The database crashes.", "It is automatically corrected."],
            correct: 1,
            explanation: "Without GROUP BY, the engine aggregates everything into one single row, throwing off non-aggregated column associations."
        }
    ]
});

// Module 4: Database Design
lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 4: Database Design",
    moduleOrder: 4,
    title: "Database Normalization (1NF, 2NF, 3NF)",
    duration: 15,
    content: `<h2>Understanding Database Normalization</h2>
<p>Database Normalization is the process of structuring a relational database to reduce data redundancy and improve data integrity.</p>
<h3>Normal Forms</h3>
<ul>
    <li><strong>1st Normal Form (1NF):</strong> Data is tabular, and each column contains atomic (indivisible) values. No repeating groups or arrays stored in cells.</li>
    <li><strong>2nd Normal Form (2NF):</strong> Must be in 1NF, and all non-key columns must depend entirely on the primary key (no partial dependencies).</li>
    <li><strong>3rd Normal Form (3NF):</strong> Must be in 2NF, and all columns must depend **only** on the primary key, and not on other non-key columns (no transitive dependencies).</li>
</ul>`,
    questions: [
        {
            question: "What is 1st Normal Form (1NF) primarily concerned with?",
            options: ["Removing duplicate database tables", "Ensuring cells contain atomic values (no lists/arrays in cells)", "Enabling index performance keys", "Setting up foreign key links"],
            correct: 1,
            explanation: "1NF requires that table attributes contain only single, indivisible values."
        },
        {
            question: "What is a transitive dependency in database design?",
            options: ["A relationship between two host databases", "A non-key column depending on another non-key column instead of the primary key", "A foreign key pointing to itself", "A temporary table lock"],
            correct: 1,
            explanation: "Transitive dependency means Column C depends on Column B, which depends on Primary Key A. 3NF resolves this by splitting them into separate tables."
        },
        {
            question: "What is a main benefit of normalising a database?",
            options: ["Faster read queries on unindexed columns", "Reduced data redundancy and prevention of update anomalies", "Fewer tables to write queries for", "Lower storage space requirements for index arrays"],
            correct: 1,
            explanation: "Normalization removes duplicate entries, ensuring that changes only need updating in one location."
        },
        {
            question: "If a student's address details are repeated on every enrollment record, which normal form is violated?",
            options: ["1NF", "2NF", "3NF", "None, this is correct design."],
            correct: 1,
            explanation: "Address details depend on the student, not the enrollment record key itself. This is a partial dependency, violating 2NF (and 3NF)."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 4: Database Design",
    moduleOrder: 4,
    title: "Foreign Keys & Integrity Constraints",
    duration: 15,
    content: `<h2>Enforcing Data Integrity</h2>
<p>To keep database relationships accurate, databases use constraints. Constraints are rules enforced on data columns to prevent garbage data.</p>
<h3>Foreign Keys</h3>
<p>A foreign key is a column that points to the primary key of another table. It ensures **referential integrity**, meaning you cannot add a lesson with a <code>module_id</code> that doesn't exist.</p>
<h3>Integrity Rules</h3>
<ul>
    <li><code>ON DELETE CASCADE</code>: If a module is deleted, all its associated lessons are deleted automatically.</li>
    <li><code>ON DELETE SET NULL</code>: If a user is deleted, keep their notes but set the <code>user_id</code> to NULL.</li>
    <li><code>NOT NULL</code>: Enforces that a column must have a value.</li>
    <li><code>UNIQUE</code>: Ensures all values in a column are distinct (e.g. <code>email</code>).</li>
</ul>`,
    questions: [
        {
            question: "What does referential integrity mean?",
            options: ["Queries run faster.", "Every foreign key value must match an existing primary key value in the referenced table.", "Tables are encrypted.", "Users are logged out on token expiration."],
            correct: 1,
            explanation: "Referential integrity prevents broken links by ensuring foreign keys point to actual records."
        },
        {
            question: "What happens if a parent record is deleted when ON DELETE CASCADE is configured?",
            options: ["The deletion is blocked.", "All child records referencing the parent are deleted automatically.", "The foreign key columns are set to NULL.", "A warning is logged but nothing changes."],
            correct: 1,
            explanation: "CASCADE propagates deletions down to child records automatically."
        },
        {
            question: "Which constraint ensures that a column cannot store blank/empty rows?",
            options: ["PRIMARY KEY", "NOT NULL", "UNIQUE", "CHECK"],
            correct: 1,
            explanation: "NOT NULL prevents columns from accepting NULL records."
        },
        {
            question: "What is the purpose of a UNIQUE constraint?",
            options: ["It makes the column the primary key.", "It ensures that no duplicate values are allowed in the column.", "It limits the column data type to strings.", "It creates a temporary index table."],
            correct: 1,
            explanation: "UNIQUE ensures that all values in the column are distinct (e.g. no two users can register with the same email)."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 4: Database Design",
    moduleOrder: 4,
    title: "Indexes & Query Optimization",
    duration: 15,
    content: `<h2>Query Optimization & Indexing</h2>
<p>As databases grow to millions of rows, searching through tables sequentially (table scan) becomes extremely slow. To speed up reads, databases use Indexes.</p>
<h3>Database Indexes</h3>
<p>An index is a data structure (usually a B-Tree) that the database engine uses to locate rows quickly without scanning the whole table. Think of it like the index of a book.</p>
<pre><code>CREATE INDEX idx_user_email ON users(email);</code></pre>
<h3>Trade-offs</h3>
<p>While indexes speed up **read queries** (<code>SELECT</code>), they slow down **write queries** (<code>INSERT</code>, <code>UPDATE</code>, <code>DELETE</code>) because the database must update the index structure every time the data changes. Use them selectively.</p>`,
    questions: [
        {
            question: "What is a primary benefit of creating an index on a column?",
            options: ["Faster insert operations", "Significantly faster read queries (SELECT) on that column", "Smaller database file size", "Automatic data normalization"],
            correct: 1,
            explanation: "Indexes provide lookup pointers, reducing table scan requirements and improving query speeds."
        },
        {
            question: "What is a trade-off of having too many indexes in a table?",
            options: ["Reads become slower.", "Writes (INSERT, UPDATE, DELETE) become slower because index tables must also be updated.", "The schema gets corrupted.", "It blocks database connections."],
            correct: 1,
            explanation: "Every write requires index rebuilding, which consumes processing time."
        },
        {
            question: "Which column type is indexed automatically by default in relational databases?",
            options: ["NOT NULL columns", "Primary Keys", "Foreign Keys", "Text columns"],
            correct: 1,
            explanation: "Primary keys are auto-indexed to ensure uniqueness and fast lookup speeds."
        },
        {
            question: "Which operation performs a sequential check of every row in a table?",
            options: ["Index scan", "Table scan (Full Table Scan)", "Join query", "B-Tree traversal"],
            correct: 1,
            explanation: "A full table scan searches every row, which is inefficient for large databases."
        }
    ]
});

lessonsData.push({
    courseId: 3,
    moduleTitle: "Module 4: Database Design",
    moduleOrder: 4,
    title: "Database Migrations & Schemas",
    duration: 15,
    content: `<h2>Managing Database Evolution</h2>
<p>As applications evolve, their database structure changes. Database Migrations are version-controlled files that track changes to the database schema over time.</p>
<h3>Why Migrations?</h3>
<p>Instead of manually running SQL scripts, migrations let the team apply schema updates (e.g. adding a new table or column) consistently across development, staging, and production environments.</p>
<h3>Up and Down migrations</h3>
<ul>
    <li><strong>Up:</strong> Describes the changes to apply (e.g. <code>ALTER TABLE ADD COLUMN</code>).</li>
    <li><strong>Down:</strong> Describes how to undo those changes (e.g. <code>ALTER TABLE DROP COLUMN</code>).</li>
</ul>`,
    questions: [
        {
            question: "What is a database migration?",
            options: ["Moving a database from one server to another physically", "Version-controlled files that modify and track database schemas over time", "Backing up table data", "Compressing database logs"],
            correct: 1,
            explanation: "Migrations track alterations to the DB schema in source control, keeping teams aligned."
        },
        {
            question: "What is the purpose of a 'down' migration script?",
            options: ["To delete the production database", "To revert/rollback the schema changes applied by the corresponding 'up' script", "To optimize indices", "To import test seed data"],
            correct: 1,
            explanation: "Down scripts undo schema modifications, returning the DB to its previous state."
        },
        {
            question: "Which SQL command is used to add a new column to an existing table?",
            options: ["UPDATE TABLE", "ALTER TABLE", "CHANGE SCHEMA", "ADD COLUMN TO"],
            correct: 1,
            explanation: "ALTER TABLE modifies the structure of an existing table."
        },
        {
            question: "Why is seeding different from migrating?",
            options: ["Migrating updates structure (schema); seeding imports sample/mock data.", "Seeding is done by developers; migrating by administrators.", "Migrating is only for SQLite; seeding is for SQL Server.", "There is no difference."],
            correct: 0,
            explanation: "Migrations build the architecture (tables/keys); seeding fills the database with initial records."
        }
    ]
});


// ==========================================
// COURSE 4: TECHNICAL WRITING
// ==========================================

// Module 1: Audience Analysis
lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 1: Audience Analysis",
    moduleOrder: 1,
    title: "Identifying Target Audiences",
    duration: 15,
    content: `<h2>Analyzing the Reader</h2>
<p>Technical writing is writing with a purpose, targeted at a specific reader. The first step in any writing project is understanding your audience.</p>
<h3>Audience Categories</h3>
<ul>
    <li><strong>End-Users:</strong> Require simple, task-oriented guides with minimal jargon (e.g. product manuals).</li>
    <li><strong>Developers/Engineers:</strong> Require precise specs, code blocks, API references, and conceptual architectures.</li>
    <li><strong>Managers/Executives:</strong> Require high-level summaries, value propositions, and operational impacts.</li>
</ul>
<p>Failing to identify the target audience results in documents that are either too simple to be useful or too complex to understand.</p>`,
    questions: [
        {
            question: "What is the first step in any technical writing project?",
            options: ["Writing the code examples", "Identifying and analyzing the target audience", "Designing the layout theme", "Choosing a publishing tool"],
            correct: 1,
            explanation: "You must know who you are writing for to select the appropriate tone, structure, and complexity."
        },
        {
            question: "Which group requires highly detailed API specs and code examples?",
            options: ["Executive managers", "End-users", "Software Developers / Engineers", "General public"],
            correct: 2,
            explanation: "Developers need code blocks, parameters, and precise types to implement integrations."
        },
        {
            question: "What happens if you write documentation for end-users using heavy technical jargon?",
            options: ["They appreciate the professionalism.", "They will struggle to understand and fail to complete tasks.", "It improves SEO ranking.", "It saves printing costs."],
            correct: 1,
            explanation: "Excessive jargon creates cognitive barriers for non-technical users trying to accomplish basic goals."
        },
        {
            question: "Which documentation is usually targeted at managers?",
            options: ["API reference guides", "High-level executive summaries and implementation case studies", "Command-line cheat sheets", "Troubleshooting source codes"],
            correct: 1,
            explanation: "Managers need to understand business value, integration effort, and outcomes, not code syntax."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 1: Audience Analysis",
    moduleOrder: 1,
    title: "Adjusting Tone & Vocabulary",
    duration: 15,
    content: `<h2>Choosing the Right Words</h2>
<p>Once you know your audience, you must adjust your vocabulary, tone, and sentence complexity accordingly.</p>
<h3>Tone Guidelines</h3>
<p>Technical documentation should be:</p>
<ul>
    <li><strong>Objective:</strong> Focus on facts, avoid marketing hype or emotional language.</li>
    <li><strong>Helpful:</strong> Maintain a constructive, guide-oriented tone.</li>
    <li><strong>Direct:</strong> Use straightforward grammar structures.</li>
</ul>
<h3>Managing Jargon</h3>
<p>Jargon represents specialized terminology. If you must use a technical term with a non-expert audience, define it on first use or link to a glossary.</p>`,
    questions: [
        {
            question: "Which tone is most appropriate for technical documentation?",
            options: ["Enthusiastic and promotional", "Objective, direct, and helpful", "Casual and humorous", "Formal and dense"],
            correct: 1,
            explanation: "Documentation should be clear and unbiased, helping the reader solve problems without distraction."
        },
        {
            question: "What is 'jargon'?",
            options: ["Grammar errors", "Specialized terms used by a specific group that others may not understand", "File extensions", "A type of code formatting"],
            correct: 1,
            explanation: "Jargon is domain-specific vocabulary. While helpful to experts, it confuses laypeople."
        },
        {
            question: "What should you do if you must introduce a complex term to beginners?",
            options: ["Ignore it and use simpler words.", "Define the term on first use, or link to a glossary.", "Assume they will look it up themselves.", "Put it in bold without explanations."],
            correct: 1,
            explanation: "Defining the term immediately keeps the reader engaged and builds their knowledge."
        },
        {
            question: "Why should documentation avoid emotional or marketing language?",
            options: ["It takes up too much memory.", "It degrades objectivity and wastes the reader's time.", "It is blocked by compilers.", "It slows down translation."],
            correct: 1,
            explanation: "Readers consult docs to find solutions quickly, not to read marketing copy."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 1: Audience Analysis",
    moduleOrder: 1,
    title: "User Documentation Personas",
    duration: 15,
    content: `<h2>Applying Personas in Technical Writing</h2>
<p>Just like UX designers, technical writers use reader personas to guide content decisions.</p>
<h3>Drafting a Writer's Persona</h3>
<p>A documentation persona focuses on:
<ul>
    <li><strong>Technical literacy:</strong> How comfortable are they with technologies related to the topic?</li>
    <li><strong>Context of use:</strong> Are they reading this in a rush during a server crash, or studying it slowly for onboarding?</li>
    <li><strong>Goal:</strong> What specific task are they trying to complete?</li>
</ul>
<p>Designing documentation with these factors in mind ensures layout formats (e.g. quick-start references vs detailed manuals) fit the reader's situation.</p>`,
    questions: [
        {
            question: "What does a documentation reader persona focus on?",
            options: ["The user's shopping habits", "The reader's technical background, context, and immediate goals", "The user's social media activity", "The reader's company revenue"],
            correct: 1,
            explanation: "Personas help writers visualize the reader's environment, knowledge level, and needs."
        },
        {
            question: "If a developer reads docs during a server outage (context of use), what format do they need?",
            options: ["A long historical introduction", "A clear, scannable troubleshooting guide or quick-reference commands", "A promotional video", "An academic thesis paper"],
            correct: 1,
            explanation: "Urgent situations demand immediate answers, bullet lists, and copy-pasteable recovery codes."
        },
        {
            question: "How does 'technical literacy' affect writing?",
            options: ["It determines the spelling rules.", "It dictates the appropriate complexity of concepts and level of explanation needed.", "It affects the page load times.", "It changes the font styling."],
            correct: 1,
            explanation: "Low literacy requires step-by-step guidance, while high literacy users prefer concise parameters."
        },
        {
            question: "Should a reader persona represent a real individual?",
            options: ["Yes, a specific client.", "No, it is a synthesized archetype representing a broader audience profile.", "Yes, the lead programmer.", "No, it represents the brand mascot."],
            correct: 1,
            explanation: "Like design personas, writing personas aggregate characteristics of common audience types."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 1: Audience Analysis",
    moduleOrder: 1,
    title: "Assessing Pre-requisite Knowledge",
    duration: 15,
    content: `<h2>Mapping Pre-requisites</h2>
<p>To avoid confusing or boring readers, you must define what knowledge is assumed. This is called assessing pre-requisite knowledge.</p>
<h3>Prerequisites section</h3>
<p>It is best practice to list assumptions at the very top of complex guides. For example:
<pre><code><strong>Prerequisites:</strong> Before starting this guide, you should have basic familiarity with HTML and CSS.</code></pre>
This sets expectations, saving time for readers who are not ready, and directing them to introductory resources first.</p>`,
    questions: [
        {
            question: "Where should pre-requisite knowledge assumptions be documented?",
            options: ["At the very end of the guide", "At the top of the document or guide", "In the database schema", "Only in the project contract"],
            correct: 1,
            explanation: "Listing prerequisites first prevents readers from wasting time on concepts they aren't prepared to implement."
        },
        {
            question: "What is the purpose of listing pre-requisites?",
            options: ["To discourage new readers from learning", "To set clear expectations and link to introductory material if needed", "To rank higher on search indexes", "To increase the word count"],
            correct: 1,
            explanation: "Prerequisites prepare the reader, ensuring they possess the core concepts required to succeed."
        },
        {
            question: "If your guide covers 'React components', which of the following is a logical pre-requisite?",
            options: ["Advanced database sharding", "Basic JavaScript and DOM concepts", "Server security certificates", "Technical writing grammar rules"],
            correct: 1,
            explanation: "React is built on JavaScript, making a foundation in JS necessary before understanding React structures."
        },
        {
            question: "How should you handle readers who lack the prerequisites?",
            options: ["Tell them they cannot read further.", "Provide links to foundational guides or tutorials.", "Ignore them entirely.", "Write the guide in multiple levels of complexity at once."],
            correct: 1,
            explanation: "Linking to intro courses keeps documentation accessible, offering learning paths to beginners."
        }
    ]
});

// Module 2: Structuring Docs
lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 2: Structuring Docs",
    moduleOrder: 2,
    title: "Creating Document Outlines",
    duration: 15,
    content: `<h2>Drafting Document Outlines</h2>
<p>Outlining is the roadmap of your writing. It structures your thoughts and ensures logical flow before you write full paragraphs.</p>
<h3>Outline Structure</h3>
<p>A good outline organizes content hierarchically. Use a logical order:
<ol>
    <li>Introduction / Goal of the document.</li>
    <li>Prerequisites / Setup steps.</li>
    <li>Core instructions (step-by-step).</li>
    <li>Troubleshooting common issues.</li>
    <li>Summary / Next steps.</li>
</ol></p>`,
    questions: [
        {
            question: "Why is creating an outline valuable before writing?",
            options: ["It formats CSS styles.", "It helps organize thoughts, ensures logical flow, and saves time during drafting.", "It generates automated code tests.", "It is required for PDF publication."],
            correct: 1,
            explanation: "Outlining builds the document skeleton, ensuring a logical flow before details are fleshed out."
        },
        {
            question: "Which section typically follows the introduction in technical guides?",
            options: ["The index glossary", "Setup / Prerequisites", "Troubleshooting tips", "The writer credits"],
            correct: 1,
            explanation: "Before executing tasks, readers must set up their environment or verify pre-requisites."
        },
        {
            question: "What does outline hierarchy represent?",
            options: ["The cost of creating sections", "The logical nesting of ideas from general topics to specific details", "The file path layout", "The font sizes in CSS"],
            correct: 1,
            explanation: "Hierarchy groups related subtopics under main headers, guiding the reading path."
        },
        {
            question: "If a guide contains 3 distinct tasks, how should the outline handle them?",
            options: ["Combine all steps into one giant list", "Create separate nested headers for each task", "Put them in the introduction", "Mention only the first task"],
            correct: 1,
            explanation: "Nesting tasks under distinct headings makes the document modular and searchable."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 2: Structuring Docs",
    moduleOrder: 2,
    title: "Design Layout & Scannability",
    duration: 15,
    content: `<h2>Writing for Scannability</h2>
<p>Online readers rarely read every word. Instead, they scan pages to find the specific info they need. Your layout must support this scanning behavior.</p>
<h3>Techniques for Scannability</h3>
<ul>
    <li><strong>Use clear headings:</strong> Headings act as visual landmarks.</li>
    <li><strong>Keep paragraphs short:</strong> Limit paragraphs to 3-4 sentences. Huge blocks of text repel readers.</li>
    <li><strong>Utilize lists:</strong> Bullet or numbered lists break down dense ideas.</li>
    <li><strong>Use visual cues:</strong> Bold key terms, put code in inline blocks, and place critical warnings in callouts.</li>
</ul>`,
    questions: [
        {
            question: "How do online readers interact with documentation?",
            options: ["They read word-for-word from start to finish.", "They scan the page looking for headings, lists, and bold text.", "They only read the summaries.", "They copy-paste the entire page into translation tools."],
            correct: 1,
            explanation: "Scanning is the dominant reading pattern on screens; layouts must assist fast searching."
        },
        {
            question: "Which formatting choice makes a list of steps easiest to follow?",
            options: ["A long single paragraph", "A bulleted list", "A numbered list", "A table matrix"],
            correct: 2,
            explanation: "Numbered lists imply sequence and order, which is ideal for step-by-step procedures."
        },
        {
            question: "What is a major risk of using massive, multi-sentence paragraphs in documentation?",
            options: ["They load slower.", "They create a 'wall of text' that readers ignore or struggle to digest.", "They break code block styles.", "They violate search terms."],
            correct: 1,
            explanation: "Large chunks of text increase cognitive load and obscure key details."
        },
        {
            question: "Why are headings useful for scannability?",
            options: ["They are required by compilers.", "They act as visual signposts outlining the content hierarchy.", "They reduce spelling mistakes.", "They replace sitemaps."],
            correct: 1,
            explanation: "Headings allow readers to jump directly to sections relevant to their immediate problem."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 2: Structuring Docs",
    moduleOrder: 2,
    title: "Headings, Paragraphs, & Lists",
    duration: 15,
    content: `<h2>Writing Structural Elements</h2>
<p>Choosing the correct structural element organizes your writing and assists screen readers in navigating your content.</p>
<h3>Headings (H1 to H6)</h3>
<p>Use headings in sequence (H1 for page title, H2 for main sections, H3 for subsections). Never skip levels (e.g. going from H2 straight to H4) as it confuses document trees.</p>
<h3>Lists</h3>
<ul>
    <li><strong>Numbered (Ordered) Lists:</strong> Use when sequence is important (e.g. installation steps).</li>
    <li><strong>Bulleted (Unordered) Lists:</strong> Use when listing items without chronological order (e.g. feature lists).</li>
</ul>`,
    questions: [
        {
            question: "When should you use a numbered list instead of a bulleted list?",
            options: ["When the items are longer than one sentence", "When the order/sequence of steps is critical", "When listing features of a product", "Numbered lists are always preferred."],
            correct: 1,
            explanation: "Numbered lists represent sequential progression, guiding users step-by-step."
        },
        {
            question: "What is a best practice for heading levels (H1, H2, H3)?",
            options: ["Select them based on text size preferences only", "Use them sequentially to define document hierarchy without skipping levels", "Use only H1 elements throughout", "Capitalize every word in H3 headings only"],
            correct: 1,
            explanation: "Sequential heading tags build a coherent tree structure for both SEO and accessibility tools."
        },
        {
            question: "Can an H3 element exist directly under an H1 without an intervening H2?",
            options: ["Yes, it is common.", "No, it skips a hierarchical level, which breaks document outlines.", "Only in footnotes.", "Only in code documentation."],
            correct: 1,
            explanation: "Skipping structural levels compromises document hierarchy and accessibility layouts."
        },
        {
            question: "What is a good guideline for list item lengths?",
            options: ["Write full paragraphs inside bullets.", "Keep them concise and focused on a single point.", "Avoid formatting bullets.", "Always make them exactly 10 words."],
            correct: 1,
            explanation: "Concise bullet points are easier to digest than paragraphs stuffed with details."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 2: Structuring Docs",
    moduleOrder: 2,
    title: "Code Examples & Callout Boxes",
    duration: 15,
    content: `<h2>Formatting Code & Callouts</h2>
<p>Technical writing often requires presenting code or calling out critical warnings.</p>
<h3>Code Formatting</h3>
<p>Code should be marked clearly using monospace fonts. Use inline code blocks for variables or small commands (e.g. <code>npm install</code>). Use fenced code blocks with language indicators for multi-line snippets.</p>
<h3>Callouts (Alerts)</h3>
<p>Use callout panels to highlight warnings, tips, or notes. Avoid overusing them, as too many callouts create visual noise and lose their impact.</p>`,
    questions: [
        {
            question: "What font style is standard for code blocks?",
            options: ["Serif (e.g. Times New Roman)", "Sans-serif (e.g. Arial)", "Monospace (e.g. Courier, Consolas)", "Cursive"],
            correct: 2,
            explanation: "Monospace fonts ensure character widths align, preserving code indentation and readability."
        },
        {
            question: "What is an inline code block used for?",
            options: ["A multi-line code script", "Highlighting variables, commands, or parameters inside normal sentences", "Writing CSS code layouts", "Referencing external links"],
            correct: 1,
            explanation: "Inline formatting (like \`code\`) visually isolates parameters from standard grammar text."
        },
        {
            question: "Why should you avoid placing 5 callout boxes on a single page?",
            options: ["It slows down rendering.", "They create visual clutter and dilute the importance of critical warnings.", "It violates CSS frameworks.", "Callouts can only be used once per site."],
            correct: 1,
            explanation: "Overuse of alerts causes banner blindness, leading readers to ignore crucial notices."
        },
        {
            question: "Which character is typically used in Markdown to create a fenced code block?",
            options: ["Asterisk (*)", "Hashmark (#)", "Backtick (`)", "Hyphen (-)"],
            correct: 2,
            explanation: "Three consecutive backticks (\`\`\`) define multi-line code blocks in markdown dialects."
        }
    ]
});

// Module 3: Writing Clearly
lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 3: Writing Clearly",
    moduleOrder: 3,
    title: "Active Voice vs Passive Voice",
    duration: 15,
    content: `<h2>Writing in the Active Voice</h2>
<p>Writing in the active voice makes your documentation clearer, shorter, and more direct.</p>
<h3>Active vs Passive</h3>
<ul>
    <li><strong>Active Voice:</strong> The subject of the sentence performs the action (e.g. "Click the button to save changes.").</li>
    <li><strong>Passive Voice:</strong> The action is performed on the subject (e.g. "The button should be clicked to save changes.").</li>
</ul>
<p>Active sentences identify who or what performs the action, making instructions feel immediate and unambiguous.</p>`,
    questions: [
        {
            question: "Which of the following is written in the ACTIVE voice?",
            options: ["The configuration file must be updated by the administrator.", "The database was restarted by the system.", "Update the configuration file.", "A token will be returned by the server."],
            correct: 2,
            explanation: "Update the configuration file is active, direct, and imperative."
        },
        {
            question: "Why is active voice preferred in instructions?",
            options: ["It sounds more scientific.", "It is direct, uses fewer words, and clearly states who or what is performing the action.", "It is easier to translate to latin.", "It is required by compiler styles."],
            correct: 1,
            explanation: "Active voice makes actions immediate, reducing ambiguities about who performs the task."
        },
        {
            question: "Identify the passive sentence:",
            options: ["Run the script.", "The server logs the error.", "An error is logged by the server.", "We recommend indexing."],
            correct: 2,
            explanation: "An error (object) is logged (action) by the server (agent) is passive."
        },
        {
            question: "Which grammatical voice makes sentences shorter on average?",
            options: ["Passive voice", "Active voice", "Conditional voice", "Subjunctive voice"],
            correct: 1,
            explanation: "Active voice eliminates auxiliary helping verbs (e.g., 'should be done by'), tightening paragraphs."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 3: Writing Clearly",
    moduleOrder: 3,
    title: "Eliminating Wordiness & Fluff",
    duration: 15,
    content: `<h2>Writing Concisely</h2>
<p>Conciseness is key in technical docs. Every word should earn its place on the page. Eliminating wordiness saves your reader time.</p>
<h3>Common Wordy Phrases & Alternatives</h3>
<ul>
    <li>"In order to" -> <strong>"To"</strong></li>
    <li>"Due to the fact that" -> <strong>"Because"</strong></li>
    <li>"With the exception of" -> <strong>"Except"</strong></li>
    <li>"At this point in time" -> <strong>"Now"</strong></li>
</ul>
<p>Review your drafts and remove words that don't add functional value.</p>`,
    questions: [
        {
            question: "What is a concise alternative to the phrase 'in order to'?",
            options: ["for the purpose of", "to", "so that it could", "in accordance with"],
            correct: 1,
            explanation: "Replacing 'in order to' with 'to' tightens the sentence without changing meaning."
        },
        {
            question: "Which sentence is most concise?",
            options: ["Click the button now in order to save your work.", "Due to the fact that changes are unsaved, click Save.", "Click Save to store your changes.", "At this point in time, it is recommended that you click the button."],
            correct: 2,
            explanation: "Click Save to store your changes is direct, concise, and lacks fluff."
        },
        {
            question: "What is 'fluff' in technical writing?",
            options: ["CSS spacing styles", "Unnecessary words or filler phrases that do not add value or information", "Image files", "Unused variables"],
            correct: 1,
            explanation: "Fluff refers to filler words that increase reading duration without providing utility."
        },
        {
            question: "Why does conciseness matter in product guides?",
            options: ["It makes pages look empty.", "It allows users to read, understand, and complete tasks faster.", "It is required by search engine indexes.", "It reduces font size requirements."],
            correct: 1,
            explanation: "Readers skim docs to solve issues; concise copy delivers answers in fewer seconds."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 3: Writing Clearly",
    moduleOrder: 3,
    title: "Using Direct Action Verbs",
    duration: 15,
    content: `<h2>Writing Action-Oriented Text</h2>
<p>Technical instructions should start with clear, direct action verbs (imperatives). This guides users through tasks step-by-step.</p>
<h3>Nominalization (Verbs turned into nouns)</h3>
<p>Nominalizations weaken sentences. Instead of using nouns, convert them back to strong verbs:</p>
<ul>
    <li>"Perform an update to the database" -> <strong>"Update the database"</strong></li>
    <li>"Conduct a review of the logs" -> <strong>"Review the logs"</strong></li>
    <li>"Make a selection of the file" -> <strong>"Select the file"</strong></li>
</ul>`,
    questions: [
        {
            question: "What is nominalization?",
            options: ["Naming variables correctly", "The practice of turning verbs into nouns, which weakens sentences", "Translating code strings", "Listing categories"],
            correct: 1,
            explanation: "Nominalization replaces active verbs with weak verb+noun phrases (e.g. make a decision instead of decide)."
        },
        {
            question: "Which of the following uses a strong direct action verb?",
            options: ["Conduct an evaluation of the output.", "Evaluate the output.", "Make a comparison of the outputs.", "Do a check on the output."],
            correct: 1,
            explanation: "Evaluate the output uses a single active action verb."
        },
        {
            question: "Instructions should typically begin with which verb form?",
            options: ["Imperative (direct command)", "Gerund (-ing form)", "Passive participle", "Future conditional"],
            correct: 0,
            explanation: "Imperative form (e.g. Click, Open, Type) tells the reader exactly what action to take next."
        },
        {
            question: "What is a benefit of replacing 'perform an installation' with 'install'?",
            options: ["It looks more formal.", "It is direct, active, and cuts unnecessary words.", "It increases vocabulary variety.", "It is easier to style."],
            correct: 1,
            explanation: "It simplifies grammar, making the instructions easier to follow."
        }
    ]
});

lessonsData.push({
    courseId: 4,
    moduleTitle: "Module 3: Writing Clearly",
    moduleOrder: 3,
    title: "Proofreading & Style Guides",
    duration: 15,
    content: `<h2>Reviewing and Styling Content</h2>
<p>Writing is only half the battle. Editing and styling ensure your documentation meets professional standards.</p>
<h3>Proofreading Checklist</h3>
<ul>
    <li><strong>Check links:</strong> Ensure all hyperlinks are functional.</li>
    <li><strong>Verify steps:</strong> Follow your own instructions on a clean setup to verify accuracy.</li>
    <li><strong>Grammar & Spelling:</strong> Clear out typos.</li>
</ul>
<h3>Style Guides</h3>
<p>Style guides (e.g. Microsoft Style Guide, Google Developer Style Guide) establish rules for capitalization, terminology, punctuation, and formatting, keeping large documentation bases consistent.</p>`,
    questions: [
        {
            question: "What is a main purpose of a documentation Style Guide?",
            options: ["To recommend database schemas", "To maintain consistency in formatting, tone, and terminology across writers", "To design website logos", "To host documentation servers"],
            correct: 1,
            explanation: "Style guides align multiple writers on standard terms, punctuation, and structural rules."
        },
        {
            question: "What is a critical task during proofreading technical instructions?",
            options: ["Writing next week's layout plans", "Physically executing every step to ensure they work exactly as written", "Checking database server status", "Changing the design palette"],
            correct: 1,
            explanation: "Validating steps yourself catches missing assumptions and outdated codes before users encounter them."
        },
        {
            question: "Which style guide is widely used for tech/software documentation?",
            options: ["AP Stylebook", "Chicago Manual of Style", "Microsoft Writing Style Guide / Google Developer Style Guide", "MLA Style Manual"],
            correct: 2,
            explanation: "Microsoft and Google publish industry-standard writing guidelines for software and hardware docs."
        },
        {
            question: "What should you do after finishing your first draft?",
            options: ["Publish it immediately.", "Set it aside, then proofread and edit it for clarity and correctness.", "Delete it and start over.", "Ask developers to rewrite it."],
            correct: 1,
            explanation: "Editing is essential; self-reviewing drafts reveals wordy sentences, confusing structures, and typos."
        }
    ]
});

// Construct SQL query inserts
let currentLessonId = 1;
let currentQuestionId = 1;
let currentModuleId = 1;
let lastModuleName = "";

for (const lesson of lessonsData) {
    const transLesson = translationsRu[currentLessonId - 1];

    if (lesson.moduleTitle !== lastModuleName) {
        const moduleTitleRu = transLesson.moduleTitle_ru.replace(/'/g, "''");
        sql += `\nINSERT INTO modules (id, course_id, title, title_ru, order_index) VALUES (${currentModuleId}, ${lesson.courseId}, '${lesson.moduleTitle.replace(/'/g, "''")}', '${moduleTitleRu}', ${lesson.moduleOrder});\n`;
        lastModuleName = lesson.moduleTitle;
        currentModuleId++;
    }

    const contentEscaped = lesson.content.replace(/'/g, "''");
    const contentRuEscaped = transLesson.content_ru.replace(/'/g, "''");
    const titleRuEscaped = transLesson.title_ru.replace(/'/g, "''");
    sql += `INSERT INTO lessons (id, module_id, title, title_ru, order_index, content, content_ru, duration_minutes) VALUES (${currentLessonId}, ${currentModuleId - 1}, '${lesson.title.replace(/'/g, "''")}', '${titleRuEscaped}', 1, '${contentEscaped}', '${contentRuEscaped}', ${lesson.duration});\n`;

    let qIdx = 0;
    for (const q of lesson.questions) {
        const transQ = transLesson.questions[qIdx];
        const optionsStr = JSON.stringify(q.options).replace(/'/g, "''");
        const optionsRuStr = JSON.stringify(transQ.options_ru).replace(/'/g, "''");
        const questionRuEscaped = transQ.question_ru.replace(/'/g, "''");
        const explanationRuEscaped = transQ.explanation_ru.replace(/'/g, "''");
        sql += `INSERT INTO quiz_questions (id, lesson_id, question, question_ru, options, options_ru, correct_option_index, explanation, explanation_ru) VALUES (${currentQuestionId}, ${currentLessonId}, '${q.question.replace(/'/g, "''")}', '${questionRuEscaped}', '${optionsStr}', '${optionsRuStr}', ${q.correct}, '${q.explanation.replace(/'/g, "''")}', '${explanationRuEscaped}');\n`;
        currentQuestionId++;
        qIdx++;
    }

    // Generate progress records for demo user
    // Course 1 (lessons 1-20): fully completed
    if (lesson.courseId === 1) {
        sql += `INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, ${currentLessonId}, datetime('now', '-${21 - currentLessonId} days'));\n`;
        sql += `INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, ${currentLessonId}, 100, 1, datetime('now', '-${21 - currentLessonId} days'));\n`;
    }
    // Course 2 (lessons 21-36): first module (lessons 21-24) fully completed, second module (25-28) partially
    else if (lesson.courseId === 2) {
        if (currentLessonId <= 24) {
            sql += `INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, ${currentLessonId}, datetime('now', '-${28 - currentLessonId} days'));\n`;
            sql += `INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, ${currentLessonId}, 100, 1, datetime('now', '-${28 - currentLessonId} days'));\n`;
        } else if (currentLessonId <= 26) {
            sql += `INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, ${currentLessonId}, datetime('now', '-1 days'));\n`;
            sql += `INSERT INTO quiz_attempts (user_id, lesson_id, score, passed, attempted_at) VALUES (1, ${currentLessonId}, 75, 1, datetime('now', '-1 days'));\n`;
        }
    }
    // Course 3 (lessons 37-52): first 2 lessons started/completed
    else if (lesson.courseId === 3) {
        if (currentLessonId <= 38) {
            sql += `INSERT INTO progress (user_id, lesson_id, completed_at) VALUES (1, ${currentLessonId}, datetime('now', '-1 hours'));\n`;
        }
    }

    currentLessonId++;
}

// Add some notes
sql += `INSERT INTO notes (user_id, lesson_id, content) VALUES (1, 1, 'Variables are like containers for storing data values. In JS we use let, const, and var. Prefer const by default.');\n`;
sql += `INSERT INTO notes (user_id, lesson_id, content) VALUES (1, 2, 'Scope determines the accessibility of variables. Block scope is introduced by let and const.');\n`;

fs.writeFileSync('db/seed.sql', sql);
console.log('seed.sql generated successfully with real quiz questions.');
