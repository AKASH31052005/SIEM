import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const QuestionQuizApp());
}

class QuestionQuizApp extends StatelessWidget {
  const QuestionQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz & Question Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
