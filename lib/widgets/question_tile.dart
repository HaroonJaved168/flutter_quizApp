import 'package:flutter/material.dart';
import '../models/question.dart';

class QuestionTile extends StatelessWidget {
  final Question question;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const QuestionTile(
      {required this.question, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(question.question),
      subtitle: Text("Type: ${question.type}"),
      trailing: IconButton(icon: Icon(Icons.delete), onPressed: onDelete),
      onTap: onTap,
    );
  }
}
