import 'package:flutter/material.dart';

class GeneratedQuestionsScreen extends StatelessWidget {
  final List<dynamic> questions;

  const GeneratedQuestionsScreen(this.questions, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generated Questions")),
      body: ListView.builder(
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final q = questions[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Q${index + 1}: ${q['question']}",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...q['options'].map<Widget>((opt) => Text("- $opt")).toList(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
