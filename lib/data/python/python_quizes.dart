import 'package:codekameleon/model/quiz_model.dart';

const List<QuizModel> pythonQuizzes = [
  QuizModel(
    question: 'Which of the following is correct about Python?',
    answer: 0,
    options: [
      'Python is an interpreted, high-level programming language.',
      'Python must be compiled before execution.',
      'Python does not support object-oriented programming.',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Python comments?',
    answer: 3,
    options: [
      'Python comments start with #',
      'Multiline comments can be written using triple quotes',
      'Comments are ignored by the Python interpreter',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'What is the maximum length of a single-line comment in Python?',
    answer: 2,
    options: [
      '256 characters',
      'Unlimited',
      'Till the end of the line',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'What does the % operator do in Python?',
    answer: 3,
    options: [
      'It performs division',
      'It is a bitwise operator',
      'It represents exponentiation',
      'It returns the remainder from division'
    ],
  ),
  QuizModel(
    question: 'What does the ++ operator do in Python?',
    answer: 1,
    options: [
      'It increments a variable by 1',
      'Python does not support ++ operator',
      'It decrements a variable by 1',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is a logical NOT operator in Python?',
    answer: 2,
    options: ['~', '!', 'not', 'None of the above'],
  ),
  QuizModel(
    question: 'Which of the following is true about Python Boolean type?',
    answer: 0,
    options: [
      'Boolean type has two values: True and False',
      'Boolean type accepts any integer value',
      'Boolean is not a data type in Python',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Python lists?',
    answer: 3,
    options: [
      'Lists can store heterogeneous elements',
      'Lists are mutable',
      'Lists support indexing and slicing',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about control flow in Python?',
    answer: 3,
    options: [
      'Control flow determines program execution path',
      'if, for, while are part of control flow',
      'Control flow allows decision making',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Python if statement?',
    answer: 3,
    options: [
      'Python supports if...else statements',
      'Python allows nesting of if...else',
      'if statements can be used with expressions',
      'All of the above'
    ],
  ),
];
  const List<QuizModel_2> pythonQuizzes=[
  QuizModel(
    question: 'Which of the following is not valid in Python?',
    answer: 1,
    options: [
      'if...elif...else',
      'if...then...else',
      'if...else',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Python match-case statement?',
    answer: 3,
    options: [
      'It is used to match values against patterns',
      'It is introduced in Python 3.10',
      'It is similar to switch-case in other languages',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Python match-case is similar to which construct in Java?',
    answer: 0,
    options: ['switch', 'if', 'for', 'None of the above'],
  ),
  QuizModel(
    question: 'Which of the following is true about Python for loop?',
    answer: 3,
    options: [
      'for loop can iterate over any iterable',
      'Python does not have traditional C-style for loop',
      'Python for loop can loop through lists, strings, etc.',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is a loop statement in Python?',
    answer: 3,
    options: ['for', 'while', 'break', 'All of the above'],
  ),
  QuizModel(
    question: 'What is the difference between while and do...while loops in Python?',
    answer: 3,
    options: [
      'while is faster',
      'do...while is faster',
      'Python supports both while and do...while',
      'Python does not support do...while loops'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Python collections?',
    answer: 3,
    options: [
      'Python has mutable and immutable collections',
      'List, Set, Dict, and Tuple are built-in collections',
      'Dict stores key-value pairs',
      'All of the above'
    ],
  ),
  QuizModel(
  question: 'Which of the following is the correct way to create a set in Python?',
  answer: 0,
  options: [
    'my_set = {1, 2, 3}',
    'my_set = [1, 2, 3]',
    'my_set = (1, 2, 3)',
    'my_set = set[]'
  ],
),

QuizModel(
  question: 'Which function is used to get the length of a list, tuple, or string in Python?',
  answer: 2,
  options: [
    'size()',
    'count()',
    'len()',
    'length()'
  ],
),

QuizModel(
  question: 'What is the output of the expression 5 ** 2 in Python?',
  answer: 1,
  options: [
    '25 (as a string)',
    '25',
    '10',
    'Error'
  ],
),
];
const List<QuizModel_3> pythonQuizzes = [
  QuizModel(
    question: 'Which of the following is used to define a function in Python?',
    answer: 0,
    options: ['def', 'function', 'fun', 'define'],
  ),
  QuizModel(
    question: 'Which of the following is the correct way to create a dictionary in Python?',
    answer: 1,
    options: [
      'my_dict = [(“a”,1), (“b”,2)]',
      'my_dict = {“a”:1, “b”:2}',
      'my_dict = [“a”:1, “b”:2]',
      'my_dict = dict(“a”,1, “b”,2)'
    ],
  ),
  QuizModel(
    question: 'Which operator is used for floor division in Python?',
    answer: 2,
    options: ['/', '%', '//', '**'],
  ),
  QuizModel(
    question: 'Which of the following is true about Python tuples?',
    answer: 3,
    options: [
      'Tuples are mutable',
      'Tuples can store only integers',
      'Tuples are indexed but cannot be nested',
      'Tuples are immutable and can store any data type'
    ],
  ),
  QuizModel(
    question: 'Which keyword is used to handle exceptions in Python?',
    answer: 0,
    options: ['try', 'catch', 'except', 'finally'],
  ),
  QuizModel(
    question: 'Which of the following is used to iterate over a sequence in Python?',
    answer: 3,
    options: ['loop()', 'repeat()', 'iterate()', 'for loop'],
  ),
  QuizModel(
    question: 'Which method adds an element to the end of a Python list?',
    answer: 0,
    options: ['append()', 'insert()', 'add()', 'extend()'],
  ),
  QuizModel(
    question: 'Which of the following is used to check the type of a variable in Python?',
    answer: 1,
    options: ['instanceof()', 'type()', 'classof()', 'checktype()'],
  ),
  QuizModel(
    question: 'Which of the following statements is used to create a class in Python?',
    answer: 0,
    options: ['class', 'def', 'object', 'struct'],
  ),
  QuizModel(
    question: 'What is the output of bool("") in Python?',
    answer: 1,
    options: ['True', 'False', 'None', 'Error'],
  ),
];

