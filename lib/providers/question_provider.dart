import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/question.dart';

class QuestionProvider extends ChangeNotifier {
  List<Question> questions = [];

  Future loadQuestions() async {
    questions = await DatabaseHelper.instance.getQuestions();
    notifyListeners();
  }

  Future addQuestion(Question q) async {
    await DatabaseHelper.instance.insertQuestion(q);
    await loadQuestions();
  }

  Future deleteQuestion(int id) async {
    await DatabaseHelper.instance.deleteQuestion(id);
    await loadQuestions();
  }

  Future updateQuestion(Question question) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'questions',
      question.toMap(),
      where: 'id = ?',
      whereArgs: [question.id],
    );
    await loadQuestions(); 
  }

}

