import 'answer.dart';
import 'question.dart';

class Quiz {
  final String title;
  final List<Question> questions;
  final List<Answer> answers = [];

  Quiz({required this.title, required this.questions});

  void addAnswer(Answer answer) {
    answers.removeWhere((a) => a.question.id == answer.question.id);
    answers.add(answer);
  }

  void resetAnswers() {
    answers.clear();
  } 
}