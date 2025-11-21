import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/question_provider.dart';
import '../models/question.dart';

class AddQuestionScreen extends StatefulWidget {
  final Question? editQuestion;

  AddQuestionScreen({this.editQuestion});

  @override
  _AddQuestionScreenState createState() => _AddQuestionScreenState();
}

class _AddQuestionScreenState extends State<AddQuestionScreen> {
  final TextEditingController questionController = TextEditingController();
  final TextEditingController optionsController = TextEditingController();
  final TextEditingController answerController = TextEditingController();

  String selectedType = "mcq";

  @override
  void initState() {
    super.initState();
    if (widget.editQuestion != null) {
      final q = widget.editQuestion!;
      selectedType = q.type;
      questionController.text = q.question;
      optionsController.text = q.options ?? '';
      answerController.text = q.answer;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<QuestionProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editQuestion != null ? "Edit Question" : "Add Question"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedType,
              items: [
                DropdownMenuItem(child: Text("MCQ"), value: "mcq"),
                DropdownMenuItem(child: Text("Fill in the Blank"), value: "fill"),
                DropdownMenuItem(child: Text("Short Answer"), value: "short"),
                DropdownMenuItem(child: Text("Long Answer"), value: "long"),
              ],
              onChanged: (value) {
                setState(() {
                  selectedType = value!;
                  optionsController.clear();
                  answerController.clear();
                });
              },
              decoration: InputDecoration(labelText: "Question Type"),
            ),
            SizedBox(height: 16),
            TextField(
              controller: questionController,
              decoration: InputDecoration(labelText: "Question Text"),
            ),
            SizedBox(height: 16),
            if (selectedType == "mcq")
              TextField(
                controller: optionsController,
                decoration: InputDecoration(
                  labelText: "Options (comma separated)",
                ),
              ),
            SizedBox(height: 16),
            TextField(
              controller: answerController,
              decoration: InputDecoration(
                labelText: "Correct Answer",
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (questionController.text.isEmpty || answerController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please fill all required fields")),
                  );
                  return;
                }

                final newQuestion = Question(
                  id: widget.editQuestion?.id,
                  type: selectedType,
                  question: questionController.text,
                  options: selectedType == "mcq" ? optionsController.text : null,
                  answer: answerController.text,
                );

                if (widget.editQuestion != null) {
                  provider.updateQuestion(newQuestion);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Question updated successfully!")),
                  );
                } else {
                  provider.addQuestion(newQuestion);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Question added successfully!")),
                  );
                }

                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  widget.editQuestion != null ? "Update Question" : "Add Question",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
