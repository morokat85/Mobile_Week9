import 'package:flutter/material.dart';
import 'package:w9_practice/model/quiz.dart';
import '../../widgets/app_button.dart';
 
class ResultScreen extends StatelessWidget {
  const ResultScreen(
      {super.key,
      required this.onReStartPressed,
      required this.score});
 
  final VoidCallback onReStartPressed;

  final int score;      // To be replaced with actual score logic
 
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("You got $score !",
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