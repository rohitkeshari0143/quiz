import 'package:codekameleon/data/c++/tutorials/data_types.dart';
import 'package:codekameleon/data/swift/tutorials/basic_syntax.dart';
import 'package:codekameleon/data/swift/tutorials/data_types.dart';
import 'package:codekameleon/data/swift/tutorials/decision_making.dart';
import 'package:codekameleon/data/swift/tutorials/functions.dart';
import 'package:codekameleon/data/swift/tutorials/introduction.dart';
import 'package:codekameleon/data/swift/tutorials/loops.dart';
import 'package:codekameleon/data/swift/tutorials/operators.dart';
import 'package:codekameleon/data/swift/tutorials/overview.dart';
import 'package:codekameleon/model/tutorial_model.dart';

const List<TutorialModel> swiftTutorials = [
  TutorialModel(
      title: "Introduction to Swift",
      description: "All about Swift programming language",
      duration: "6 min",
      content: introduction_to_swift,
  ),
  TutorialModel(
      title: "Swift Overview",
      description: "A brief history of Swift programming language",
      duration: "9 min",
      content: overview_of_swift,
  ),
  TutorialModel(
      title: "Basic syntax of Swift",
      description: "The first step is getting to know the basics of Swift",
      duration: "15 min",
      content: basic_syntax_of_swift
  ),
  TutorialModel(
      title: "Swift Operators",
      description: "Let us learn about the operators in Swift",
      duration: "11 min",
      content: operators_in_swift
  ),
  TutorialModel(
      title: "Data types in Swift",
      description: "Different data types in Swift",
      duration: "10 min",
      content: data_types_in_swift
  ),
  TutorialModel(
      title: "Decision Making in Swift",
      description: "Learn how to use conditions in Swift",
      duration: "7 min",
      content: decision_making_in_swift
  ),
  TutorialModel(
      title: "Loops in Swift",
      description: "Learn how to use loops in Swift",
      duration: "6 min",
      content: loops_in_swift
  ),
  TutorialModel(
      title: "Functions in Swift",
      description: "Learn about functions in Swift",
      duration: "14 min",
      content: functions_in_swift
  ),
];