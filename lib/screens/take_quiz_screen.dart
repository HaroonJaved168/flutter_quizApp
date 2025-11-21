import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/question_provider.dart';
import 'report_screen.dart';

class TakeQuizScreen extends StatefulWidget {
  @override
  _TakeQuizScreenState createState() => _TakeQuizScreenState();
}

class _TakeQuizScreenState extends State<TakeQuizScreen> {
  int currentIndex = 0;
  List<String> userAnswers = [];

  TextEditingController answerController = TextEditingController();
  String? selectedMCQOption;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<QuestionProvider>(context);
    final questions = provider.questions;

    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Take Quiz")),
        body: Center(child: Text("No questions added. Please add questions first.")),
      );
    }

    final currentQuestion = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text("Question ${currentIndex + 1} / ${questions.length}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentQuestion.question,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            if (currentQuestion.type == "mcq")
              ...?currentQuestion.options
                  ?.split(",")
                  .map((option) => RadioListTile<String>(
                title: Text(option),
                value: option,
                groupValue: selectedMCQOption,
                onChanged: (value) {
                  setState(() {
                    selectedMCQOption = value;
                  });
                },
              ))
                  .toList(),
            if (currentQuestion.type != "mcq")
              TextField(
                controller: answerController,
                decoration: InputDecoration(
                  labelText: "Your Answer",
                ),
              ),
            Spacer(),
            ElevatedButton(
              onPressed: () {

                String answer = currentQuestion.type == "mcq"
                    ? (selectedMCQOption ?? "")
                    : answerController.text.trim();
                if (answer.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please provide an answer")),
                  );
                  return;
                }
                userAnswers.add(answer);


                answerController.clear();
                selectedMCQOption = null;


                if (currentIndex + 1 < questions.length) {
                  setState(() {
                    currentIndex++;
                  });
                } else {

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReportScreen(
                        questions: questions,
                        userAnswers: userAnswers,
                      ),
                    ),
                  );
                }
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  currentIndex + 1 < questions.length ? "Next" : "Finish",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
