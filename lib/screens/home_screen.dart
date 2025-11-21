import 'package:flutter/material.dart';
import 'package:quiz_app/screens/take_quiz_screen.dart';
import 'add_question_screen.dart';
import 'manage_questions_screen.dart';


class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quiz App")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => AddQuestionScreen()));
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text("Add Quiz Questions", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => TakeQuizScreen()));
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text("Take Quiz", style: TextStyle(fontSize: 20)),
                ),
              ),

              SizedBox(height: 50,),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ManageAddQuestionsScreen()),
                  );
                },
                child: Text("Add / Manage Questions"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
