import 'package:flutter/material.dart';
import 'package:w9_practice/model/quiz.dart';
import '../../widgets/app_button.dart';
 
class ResultScreen extends StatelessWidget {
  const ResultScreen(
      {super.key,
      required this.quiz,
      required this.onReStartPressed});
 
  final VoidCallback onReStartPressed;
  final Quiz quiz;
  
    int get score {
    int count = 0;
    for (var answer in quiz.answers) {
      if (answer.isGood()) {
        count++;
      }
    }
    return count;
  }
 
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text( "You got $score on ${quiz.questions.length} questions",
          style : const TextStyle(fontSize: 25, color: Colors.white)),
        
          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          )
        ],
      ),
    );
  }
} 