import 'package:codekameleon/data/swift/tutorials/introduction.dart';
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
];