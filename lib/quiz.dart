import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';
import 'package:quiz/start_screen.dart';
import 'package:quiz/question_screen.dart';
import 'package:quiz/results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswer = [];
  var activeScreen = "StartScreen";

  void switchScreen() {
    setState(() {
      activeScreen = 'QuestionScreen';
    });
  }

  void choosedAnswer(String answer) {
    selectedAnswer.add(answer);
    if (selectedAnswer.length == questions.length) {
      setState(() {
        activeScreen = 'ResultScreen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget screenwid = StartScreen(switchScreen);
    if (activeScreen == 'QuestionScreen') {
      screenwid = QuestionScreen(choosedAnswer);
    }
    if (activeScreen == 'ResultScreen') {
      screenwid = ResultsScreen(selectedAnswer);
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, const Color.fromARGB(255, 186, 206, 214)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenwid,
        ),
      ),
    );
  }
}
