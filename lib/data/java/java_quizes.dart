import 'package:codekameleon/model/quiz_model.dart';

const List<QuizModel> javaQuizzes = [
  QuizModel(
    question: 'Which of the following is true about Java?',
    answer: 3,
    options: [
      'Java is a compiled language only',
      'Java is an interpreted language only',
      'Java does not support object-oriented programming',
      'Java is a compiled and interpreted object-oriented language'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Java comments?',
    answer: 3,
    options: [
      'Single-line comments use //',
      'Multi-line comments use /*...*/',
      'Javadoc comments use /**...*/',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which keyword is used to define a constant in Java?',
    answer: 0,
    options: [
      'final',
      'const',
      'static',
      'immutable'
    ],
  ),
  QuizModel(
    question: 'What does the % operator do in Java?',
    answer: 3,
    options: [
      'It performs division',
      'It is a logical AND operator',
      'It represents XOR operation',
      'It gives the remainder from division (modulus)'
    ],
  ),
  QuizModel(
    question: 'Which of the following is the increment operator in Java?',
    answer: 0,
    options: [
      '++',
      '**',
      '+=',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is the logical NOT operator in Java?',
    answer: 1,
    options: ['~', '!', 'not', 'None of the above'],
  ),
  QuizModel(
    question: 'Which of the following is true about Java boolean type?',
    answer: 0,
    options: [
      'It has two values: true and false',
      'true and false are represented as 1 and 0',
      'Java allows boolean to be converted into integers implicitly',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Java arrays?',
    answer: 3,
    options: [
      'Java arrays are fixed in size once created',
      'Arrays can hold primitive types or objects',
      'Arrays are zero-indexed',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about control flow in Java?',
    answer: 3,
    options: [
      'It decides the order of statement execution',
      'It includes if, switch, loops',
      'It is essential for program logic',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Java if statement?',
    answer: 3,
    options: [
      'Java supports if, if-else, and nested if',
      'Conditions must return a boolean',
      'Curly braces are optional for single statements',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is invalid in Java?',
    answer: 1,
    options: [
      'if...else',
      'if...then...else',
      'if...else if...else',
      'None of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about switch in Java?',
    answer: 3,
    options: [
      'It replaces multiple if-else blocks',
      'It uses case and break keywords',
      'It can use enum, int, char, String (Java 7+)',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which Java construct is similar to Kotlin when?',
    answer: 0,
    options: ['switch', 'for', 'if', 'None of the above'],
  ),
  QuizModel(
    question: 'Which of the following is true about Java for loop?',
    answer: 3,
    options: [
      'It can use index variable and condition',
      'It supports enhanced for loop (for-each)',
      'It can iterate over arrays and collections',
      'All of the above'
    ],
  ),
  QuizModel(
    question: 'Which of the following are looping statements in Java?',
    answer: 3,
    options: ['for', 'while', 'do...while', 'All of the above'],
  ),
  QuizModel(
    question: 'What is the difference between while and do...while in Java?',
    answer: 2,
    options: [
      'while is always faster',
      'do...while is more efficient',
      'while checks condition before loop body, do...while checks after at least one execution',
      'There is no difference'
    ],
  ),
  QuizModel(
    question: 'Which of the following is true about Java Collections Framework?',
    answer: 3,
    options: [
      'It includes interfaces like List, Set, and Map',
      'It supports both generic and non-generic types',
      'Collections can be synchronized using utility classes',
      'All of the above'
    ],
  ),
];
