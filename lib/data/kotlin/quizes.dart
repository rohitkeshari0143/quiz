import 'package:codekameleon/model/quiz_model.dart';

const List<QuizModel_1> kotlinQuizzes = [
  QuizModel(
    question: 'Which of the following statement is correct in Kotlin?',
    answer: 0,
    options: [
      'A Kotlin program must have a main() function',
      'A Kotlin program can be compiled without a main() function',
      'It is mandatory to have a print() or println() functions in a Kotlin program',
      'All statements are correct from Kotlin programming point of view'
    ],
  ),
  QuizModel(
    question:
        'Which of the following statements is correct about Kotlin Comments:',
    answer: 3,
    options: [
      'Kotlin comments are ignored by the compiler',
      'Kotlin comments helps programmer to increase the readability of the code',
      'Kotlin supports nested comments',
      'All of the above'
    ],
  ),
  QuizModel(
    question: ' What could be the length of a Kotlin Single-line comment:',
    answer: 2,
    options: [
      '256 characters',
      'Infinite',
      'Till the end of the line',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'What does the Kotlin operator % do?',
    answer: 3,
    options: [
      'It is used to divide a number by another number.',
      'Kotlin does not support any such operator',
      'This is bitwise XOR operator',
      'This is called modulus operator and returns the division remainder.'
    ],
  ),
  QuizModel(
    question: 'What does Kotlin operator ++ do?',
    answer: 2,
    options: [
      'It is used to add two values',
      'There is no any such operators like ++ in Kotlin',
      'This is called unary increment operator',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is a logical inverse operator:',
    answer: 1,
    options: [
      'inv()'
     '!'
     '&&'
     '||'
     ],
  ),
  QuizModel(
    question: 'Which of the following is true about Kotlin Boolean Data type?',
    answer: 0,
    options: [
      'Boolean data type can have two values true and false',
      'Boolean data type can have two values 0 and 1',
      'We can assign Boolean value to integer variable',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Kotlin Arrays?',
    answer: 3,
    options: [
      'Kotlin arrays are capable to store all data types.',
      'Kotlin arrays can be created using either arrayOf() or arrayOfNulls() functions.',
      'Kotlin provides a rich set of properties and functions to manipulate arrays.',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Control Flow Statement?',
    answer: 3,
    options: [
      'Control flow controls the execution of the program',
      'Loops and Decision Statements are part of control flow',
      'Control flow is an essential part of modern programming languages',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Kotlin if expression?',
    answer: 3,
    options: [
      'Kotlin support traditional if...else expression.',
      'Kotlin if...else expression can be nested.',
      'Kotlin if...else expression returns a value which can be assigned to a variable.',
      'All of the above'
    ],
  ),
];
  const List<QuizModel_2> kotlinQuizzes=[
  QuizModel(
    question: 'Which of the following is not supported by Kotlin?',
    answer: 1,
    options: [
      'if...else if...else',
      'if...then...else',
      'if...else...',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Kotlin when expression?',
    answer: 3,
    options: [
      'It is used to compare a single value against multiple conditions',
      'Kotlin when expression can be used in place of if..else if expression',
      'Kotlin when branches can be integer, string, array or ranges',
      'All of the above'
    ],
  ),
  QuizModel(
    question:
        'Kotlin when is inspired by which of the following Java statement?',
    answer: 0,
    options: [
      'switch statement',
      'if statement',
      'do...while statement',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Kotlin for loop?',
    answer: 3,
    options: [
      'It is used to loop through an iterator.',
      'Kotlin does not provide conventional for loop like C, C++ or Java.',
      'Kotlin for loop is equivalent to the foreach loop in languages like C#.',
      'All of the above',
    ],
  ),
  QuizModel(
    question: 'Which of the following is a loop statement in Kotlin?',
    answer: 3,
    options: ['for', 'while', 'do...while', 'All of the above'],
  ),
  QuizModel(
    question: 'What is difference between while and do...while loops?',
    answer: 2,
    options: [
      'while loop is faster than do...while loop',
      'do...while loop is faster than while loop',
      'while loop checks condition before executing its body, where as do...while checksthe condition after executing its body atleast once.',
      'There is no difference between two types of loops'
    ],
  ),
  QuizModel(
      question: 'Which of the following is true about Kotlin Collections?',
      answer: 3,
      options: [
        'Kotlin provides mutable and immutable collection',
        'List, Set and Map are Kotlin Collections',
        'Kotlin Map can store values in Key-Value pairs',
        'All of the above'
      ])
    QuizModel(
  question: 'What is the correct way to declare a nullable variable in Kotlin?',
  answer: 2,
  options: [
    'var name: String',
    'val name: String',
    'var name: String?',
    'val name: String!'
  ],
),

QuizModel(
  question: 'Which keyword is used to create a Singleton class in Kotlin?',
  answer: 1,
  options: [
    'class',
    'object',
    'singleton',
    'static'
  ],
),

QuizModel(
  question: 'Which function is used to start a coroutine in Kotlin?',
  answer: 0,
  options: [
    'launch()',
    'start()',
    'run()',
    'async()'
  ],
),
];
const List<QuizModel_3> kotlinQuizzes = [
  QuizModel(
    question: 'Which of the following is used to define a read-only variable in Kotlin?',
    answer: 1,
    options: ['var', 'val', 'let', 'const'],
  ),
  QuizModel(
    question: 'What is the default visibility modifier for classes in Kotlin?',
    answer: 2,
    options: ['private', 'protected', 'public', 'internal'],
  ),
  QuizModel(
    question: 'Which of the following is true about Kotlin nullable types?',
    answer: 3,
    options: [
      'Nullable types can never hold null',
      'Non-null types can hold null',
      'All variables in Kotlin are nullable by default',
      'Use "?" to declare a variable that can hold null'
    ],
  ),
  QuizModel(
    question: 'Which of the following functions is used to iterate over a collection in Kotlin?',
    answer: 0,
    options: ['forEach()', 'map()', 'filter()', 'reduce()'],
  ),
  QuizModel(
    question: 'Which of the following is the correct way to define a lambda expression in Kotlin?',
    answer: 2,
    options: [
      'val sum = fun(a, b) { return a + b }',
      'val sum = (a, b) -> { a + b }',
      'val sum = { a: Int, b: Int -> a + b }',
      'val sum = lambda(a, b) { a + b }'
    ],
  ),
  QuizModel(
    question: 'Which keyword is used to inherit a class in Kotlin?',
    answer: 1,
    options: ['implements', 'open', 'extends', 'override'],
  ),
  QuizModel(
    question: 'Which function is used to check if a string starts with a specific prefix in Kotlin?',
    answer: 0,
    options: ['startsWith()', 'contains()', 'matches()', 'substring()'],
  ),
  QuizModel(
    question: 'Which collection in Kotlin preserves the order of elements and allows duplicates?',
    answer: 1,
    options: ['Set', 'List', 'Map', 'MutableMap'],
  ),
  QuizModel(
    question: 'Which keyword is used to declare a function in Kotlin?',
    answer: 0,
    options: ['fun', 'function', 'def', 'method'],
  ),
  QuizModel(
    question: 'What is the correct way to create a companion object in Kotlin?',
    answer: 2,
    options: [
      'object MyClass { companion }',
      'class MyClass { companion }',
      'class MyClass { companion object }',
      'object MyClass { static }'
    ],
  ),
];

