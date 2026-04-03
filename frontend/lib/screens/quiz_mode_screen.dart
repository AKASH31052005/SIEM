import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../api_service.dart';
import 'result_screen.dart';

class QuizModeScreen extends StatefulWidget {
  final String text;
  final PlatformFile? file;
  final int numQuestions;

  const QuizModeScreen({
    super.key,
    required this.text,
    required this.file,
    required this.numQuestions,
  });

  @override
  State<QuizModeScreen> createState() => _QuizModeScreenState();
}

class _QuizModeScreenState extends State<QuizModeScreen> {
  List<dynamic> questions = [];
  int currentIndex = 0;
  int score = 0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  Future<void> loadQuestions() async {
    final result = await ApiService.fetchQuestions(
      text: widget.text,
      file: widget.file,
      types: ['mcq'],
      number: widget.numQuestions,
      quizMode: true,
    );
    setState(() {
      questions = result;
      isLoading = false;
    });
  }

  void checkAnswer(int selectedIndex) {
    final correctIndex = questions[currentIndex]['correct'];
    if (selectedIndex == correctIndex) score++;

    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(score: score, total: questions.length),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final q = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Q${currentIndex + 1}: ${q["question"]}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ...List.generate(q['options'].length, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: ElevatedButton(
                  onPressed: () => checkAnswer(i),
                  child: Text(q['options'][i]),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
