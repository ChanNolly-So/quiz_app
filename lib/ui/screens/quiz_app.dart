import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
enum Pages {welcome, question, result}

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {

  Pages currentScreen = Pages.welcome;

  int currentQuestionIndex = 0;

  List <Question> get questions => widget.quizService.quiz.questions;
  
  Question get currentQuestion => questions[currentQuestionIndex];

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentQuestionIndex=0;
      currentScreen =Pages.question;
    });
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    widget.quizService.setPlayerAnswer(currentQuestion, answer);

    setState(() {
     if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        currentScreen = Pages.result;
      }
    });
    
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen
    widget.quizService.resetQuiz();
    setState(() {
      currentQuestionIndex = 0;
      currentScreen = Pages.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child:  switch (currentScreen) {
            // TODO: Handle this case.
            Pages.welcome => WelcomeScreen(title: widget.quizService.quiz.title, onStartPresssed: onStartPressed),
            // TODO: Handle this case.
            Pages.question => QuestionScreen(question:  currentQuestion , onAnswerSelected: onAnswerSelected),
            // TODO: Handle this case.
            Pages.result => ResultScreen(quiz : widget.quizService.quiz ,onReStartPressed: onReStartPressed),
          },
        ),
      ),
    );
  }
}
