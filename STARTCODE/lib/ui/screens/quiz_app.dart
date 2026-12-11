import 'package:flutter/material.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'result/result_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  bool isStartQuiz = false;
  int currentQuestion = 0;
  bool isFinishQuiz = false;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      isStartQuiz = true;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    widget.quizService.addAnswer(answer);
    setState(() {
      if (currentQuestion < 1) {
        currentQuestion++;
      } else {
        isFinishQuiz = true;
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      isStartQuiz = false;
      isFinishQuiz = false;
      currentQuestion = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: !isStartQuiz
              ? WelcomeScreen(
                  title: widget.quizService.quiz.title,
                  onStartPresssed: onStartPressed,
                )
              : isFinishQuiz
              ? ResultScreen(
                onReStartPressed: onReStartPressed,
                score: widget.quizService.calculateScore(),
                )
              : QuestionScreen(
                  question: widget.quizService.quiz.questions[currentQuestion],
                  onAnswerSelected: onAnswerSelected,
                ),
        ),
      ),
    );
  }
}
