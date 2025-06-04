import 'package:codekameleon/data/swift/tutorials/basic_syntax.dart';
import 'package:codekameleon/data/swift/tutorials/introduction.dart';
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
];