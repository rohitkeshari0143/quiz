
import 'package:codekameleon/model/quiz_model.dart';

const List<QuizModel_1> swiftQuizzes = [
  QuizModel(
    question: 'Which of the following is true about Swift?',
    answer: 3,
    options: [
      'Swift is a compiled language only for Apple platforms',
      'Swift is a dynamically typed language',
      'Swift cannot be used for server-side development',
      'Swift is a powerful, type-safe, multi-paradigm language developed by Apple'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift comments?',
    answer: 3,
    options: [
      'Single-line comments use //',
      'Multi-line comments use /*...*/',
      'Swift supports nested multiline comments',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which keyword is used to declare constants in Swift?',
    answer: 0,
    options: [
      'let',
      'const',
      'final',
      'var'
    ],
  ),
  QuizModel(
    question: 'What does the % operator do in Swift?',
    answer: 3,
    options: [
      'It performs exponentiation',
      'It’s a logical AND operator',
      'It divides a number and returns quotient',
      'It returns the remainder from division (modulus)'
    ],
  ),
  QuizModel(
    question: 'What does the ++ operator do in Swift?',
    answer: 1,
    options: [
      'It increments a variable by 1',
      'Swift no longer supports ++ operator',
      'It decrements a variable by 1',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is the logical NOT operator in Swift?',
    answer: 2,
    options: ['~', 'not', '!', 'None of the above'],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift Bool type?',
    answer: 0,
    options: [
      'Swift Bool type has only true and false values',
      'Bool values can be any number',
      'Booleans in Swift are stored as strings',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift Arrays?',
    answer: 3,
    options: [
      'Swift arrays are ordered collections',
      'Arrays can be mutable or immutable based on declaration',
      'Swift arrays support many built-in functions like map, filter, reduce',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about control flow in Swift?',
    answer: 3,
    options: [
      'Swift supports if, switch, while, for-in',
      'Control flow enables decision-making and looping',
      'Swift supports pattern matching in control flow',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift if statement?',
    answer: 3,
    options: [
      'Swift uses boolean expressions for if conditions',
      'if statements can be nested',
      'Swift allows use of if as an expression',
      'All of the above'
    ],
  ),
];
  const List<QuizModel_2> swiftQuizzes=[
  QuizModel(
    question: 'Which of the following is invalid in Swift?',
    answer: 1,
    options: [
      'if...else',
      'if...then...else',
      'if...else if...else',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift switch statements?',
    answer: 3,
    options: [
      'Swift switch statements support pattern matching',
      'Every case must have at least one executable statement',
      'The default case is optional but recommended',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Swift switch statements are more powerful than which construct in other languages?',
    answer: 0,
    options: ['C-like switch', 'JavaScript if', 'Python elif', 'None of the above'],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift for-in loop?',
    answer: 3,
    options: [
      'It is used to iterate over collections, ranges, and sequences',
      'It is simpler and safer than traditional C-style loops',
      'It can use underscore (_) if the index isn’t needed',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following are looping statements in Swift?',
    answer: 3,
    options: ['for-in', 'while', 'repeat-while', 'All of the above'],
  ),
  QuizModel(
    question: 'What is the difference between while and repeat-while loops in Swift?',
    answer: 2,
    options: [
      'while is always faster',
      'repeat-while is more efficient',
      'while checks the condition before executing; repeat-while checks it after one execution',
      'There is no difference'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift Collections?',
    answer: 3,
    options: [
      'Swift has Arrays, Sets, and Dictionaries as primary collection types',
      'Collections can be declared as constant or variable',
      'Swift Collections support functional programming methods like map and reduce',
      'All of the above'
    ],
  ),
  QuizModel(
  question: 'Which keyword is used to declare a constant in Swift?',
  answer: 1,
  options: ['var', 'let', 'const', 'final'],
),

QuizModel(
  question: 'Which of the following is true about Swift optionals?',
  answer: 3,
  options: [
    'Optionals can never hold a nil value',
    'Optionals are the same as null in other languages',
    'You do not need to unwrap optionals before use',
    'Optionals may contain a value or nil, and can be safely unwrapped'
  ],
),

QuizModel(
  question: 'Which method is used to iterate over elements in a Swift array?',
  answer: 0,
  options: ['for-in loop', 'foreach()', 'map()', 'while loop'],
),
];
import '../../model/quiz_model.dart';

const List<QuizModel_3> swiftQuizzes = [
  QuizModel(
    question: 'Which of the following is the correct way to declare a variable in Swift?',
    answer: 1,
    options: ['let name = "John"', 'var name = "John"', 'const name = "John"', 'variable name = "John"'],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift optionals?',
    answer: 3,
    options: [
      'Optionals cannot be nil',
      'Optionals are automatically unwrapped',
      'Optionals are the same as forced unwrapping',
      'Optionals may contain a value or nil and must be safely unwrapped'
    ],
  ),
  QuizModel(
    question: 'Which Swift collection type preserves order and allows duplicate values?',
    answer: 0,
    options: ['Array', 'Set', 'Dictionary', 'Tuple'],
  ),
  QuizModel(
    question: 'Which Swift keyword is used to create a type method or property shared across all instances?',
    answer: 2,
    options: ['class', 'static', 'class/static combination', 'object'],
  ),
  QuizModel(
    question: 'Which loop is guaranteed to execute at least once in Swift?',
    answer: 1,
    options: ['for-in loop', 'repeat-while loop', 'while loop', 'foreach loop'],
  ),
  QuizModel(
    question: 'Which of the following is the correct way to define a function with no return value in Swift?',
    answer: 0,
    options: ['func greet() { print("Hello") }', 'function greet() { print("Hello") }', 'def greet() { print("Hello") }', 'func greet: Void { print("Hello") }'],
  ),
  QuizModel(
    question: 'Which Swift keyword is used for inheritance?',
    answer: 1,
    options: ['extends', ':', 'inherit', 'superclass'],
  ),
  QuizModel(
    question: 'Which method is used to filter elements from a Swift collection?',
    answer: 2,
    options: ['map()', 'reduce()', 'filter()', 'sort()'],
  ),
  QuizModel(
    question: 'Which of the following is true about Swift dictionaries?',
    answer: 3,
    options: [
      'Dictionaries store key-value pairs',
      'Keys in dictionaries are unique',
      'Values can be duplicated',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'What is the correct way to safely unwrap an optional in Swift?',
    answer: 0,
    options: ['if let value = optionalVar { /* use value */ }', 'optionalVar!', 'optionalVar?', 'unwrap(optionalVar)'],
  ),
];

