import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';
import 'package:quiz/question_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen(this.chossenans, {super.key});
  final List<String> chossenans;

  List<Map<String, Object>> getSummary() {
    // This function should return a summary of the answers
    // For simplicity, we will just return the list of chosen answers
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < chossenans.length; i++) {
      summary.add({
        'question_index': i,
        'answer': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chossenans[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummary();
    final numTotalQuestions = questions.length;
    final numCorrectAnswers = summaryData.where((data) {
      return data['user_answer'] ==
          data['correct_answer']; // Replace with actual logic to check if the answer is correct
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "You Answered $numCorrectAnswers numbers  Questions Correctly out of $numTotalQuestions!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            QuestionSummary(summaryData),
            TextButton(onPressed: () {}, child: Text("Restart Quiz")),
          ],
        ),
      ),
    );
  }
}
