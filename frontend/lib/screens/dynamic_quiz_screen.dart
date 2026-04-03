import 'package:flutter/material.dart';
import '../models/question_model.dart';
import 'result_screen.dart';
import '../widgets/answer_button.dart';

class DynamicQuizScreen extends StatefulWidget {
  final List<dynamic> questions;

  const DynamicQuizScreen(this.questions, {super.key});

  @override
  State<DynamicQuizScreen> createState() => _DynamicQuizScreenState();
}

class _DynamicQuizScreenState extends State<DynamicQuizScreen> {
  int currentIndex = 0;
  int score = 0;
  List<QuestionModel> parsedQuestions = [];
  List<int> selected = [];

  @override
  void initState() {
    super.initState();
    parsedQuestions =
        widget.questions.map((q) => QuestionModel.fromJson(q)).toList();
    selected = List.filled(parsedQuestions.length, -1);
  }

  void checkAnswer(int choice) {
    setState(() {
      selected[currentIndex] = choice;
      if (choice == parsedQuestions[currentIndex].correctIndex) score++;
      if (currentIndex < parsedQuestions.length - 1) {
        currentIndex++;
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => ResultScreen(score: score, total: parsedQuestions.length)),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = parsedQuestions[currentIndex];
    return Scaffold(
      appBar: AppBar(title: const Text("Quiz")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Q${currentIndex + 1}: ${question.question}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ...List.generate(question.options.length, (i) {
              return AnswerButton(
                text: question.options[i],
                onTap: () => checkAnswer(i),
              );
            }),
          ],
        ),
      ),
    );
  }
}
