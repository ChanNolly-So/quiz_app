import 'package:w9_practice/model/answer.dart';

import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: 'q1',
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: 'q2',
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void setPlayerAnswer(Question question, String answerChoice) {
  quiz.addAnswer(Answer(question: question, answerChoice: answerChoice));
}

  void resetQuiz () {
    quiz.resetAnswers();
  }
}
