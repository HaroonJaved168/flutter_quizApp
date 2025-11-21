import 'package:flutter/material.dart';
import '../models/question.dart';

class ReportScreen extends StatelessWidget {
  final List<Question> questions;
  final List<String> userAnswers;

  ReportScreen({required this.questions, required this.userAnswers});

  @override
  Widget build(BuildContext context) {
    int correctCount = 0;

    for (int i = 0; i < questions.length; i++) {
      if (questions[i].answer.trim().toLowerCase() ==
          userAnswers[i].trim().toLowerCase()) {
        correctCount++;
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text("Quiz Report")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Score: $correctCount / ${questions.length}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (_, index) {
                  final q = questions[index];
                  final userAnswer = userAnswers[index];
                  final isCorrect = q.answer.trim().toLowerCase() ==
                      userAnswer.trim().toLowerCase();

                  return Card(
                    color: isCorrect ? Colors.green[100] : Colors.red[100],
                    child: ListTile(
                      title: Text(
                        "${index + 1}. ${q.question}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text("Your Answer: $userAnswer"),
                          Text("Correct Answer: ${q.answer}"),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text("Back to Home"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
