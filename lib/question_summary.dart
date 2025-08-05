import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return Row(
              children: [
                Text(((data['question_index'] as int) + 1).toString()),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['answer'] as String),
                      const SizedBox(height: 5),
                      Text(data['correct_answer'] as String),
                      Text(data['user_answer'] as String),
                    ],
                  ),
                ),
              ],
            );
          }).toList(), // <--- important: convert Iterable to List
        ),
      ),
    );
  }
}
