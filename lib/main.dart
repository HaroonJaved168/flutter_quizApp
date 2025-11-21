import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/question_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => QuestionProvider()..loadQuestions(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Quiz App",
        theme: ThemeData(primarySwatch: Colors.blue),
        home: HomeScreen(),
      ),
    );
  }
}
