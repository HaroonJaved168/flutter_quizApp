import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/question_provider.dart';
import '../models/question.dart';

class ManageAddQuestionsScreen extends StatefulWidget {
  @override
  _ManageAddQuestionsScreenState createState() =>
      _ManageAddQuestionsScreenState();
}

class _ManageAddQuestionsScreenState extends State<ManageAddQuestionsScreen> {
  final TextEditingController questionController = TextEditingController();
  final TextEditingController optionsController = TextEditingController();
  final TextEditingController answerController = TextEditingController();

  String selectedType = "mcq";
  Question? editingQuestion; // current question being edited

  @override
  void initState() {
    super.initState();
    final provider =
    Provider.of<QuestionProvider>(context, listen: false);
    provider.loadQuestions(); // load questions from DB
  }

  void clearForm() {
    questionController.clear();
    optionsController.clear();
    answerController.clear();
    selectedType = "mcq";
    editingQuestion = null;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<QuestionProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Add / Manage Questions")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Add / Edit Form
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
              decoration: InputDecoration(labelText: "Correct Answer"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (questionController.text.isEmpty ||
                    answerController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please fill all required fields")),
                  );
                  return;
                }

                final newQuestion = Question(
                  id: editingQuestion?.id,
                  type: selectedType,
                  question: questionController.text,
                  options:
                  selectedType == "mcq" ? optionsController.text : null,
                  answer: answerController.text,
                );

                if (editingQuestion != null) {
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

                clearForm();
              },
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  editingQuestion != null ? "Update Question" : "Add Question",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            SizedBox(height: 30),
            Divider(),
            SizedBox(height: 10),

            // Display all questions
            Text(
              "All Questions",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            provider.questions.isEmpty
                ? Text("No questions added yet.")
                : ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: provider.questions.length,
              itemBuilder: (_, index) {
                final q = provider.questions[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 5),
                  child: ListTile(
                    title:
                    Text("${q.type.toUpperCase()}: ${q.question}"),
                    subtitle: Text("Answer: ${q.answer}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            setState(() {
                              editingQuestion = q;
                              selectedType = q.type;
                              questionController.text = q.question;
                              optionsController.text = q.options ?? '';
                              answerController.text = q.answer;
                            });
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: Text("Confirm Delete"),
                                content: Text(
                                    "Are you sure you want to delete this question?"),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context),
                                    child: Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      provider.deleteQuestion(q.id!);
                                      Navigator.pop(context);
                                    },
                                    child: Text("Delete"),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
