import 'question.dart';

class Answer {
  final Question question;
  final String answerChoice;

  const Answer({
    required this.question,
    required this.answerChoice,
  });

  bool isGood() => answerChoice == question.goodAnswer;
}