import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../api_service.dart';

class QuizTypeScreen extends StatefulWidget {
  final String text;
  final PlatformFile? file;
  final int numQuestions;

  const QuizTypeScreen({
    super.key,
    required this.text,
    required this.file,
    required this.numQuestions,
  });

  @override
  State<QuizTypeScreen> createState() => _QuizTypeScreenState();
}

class _QuizTypeScreenState extends State<QuizTypeScreen> {
  final List<String> selectedTypes = [];
  List<dynamic> questions = [];
  bool isLoading = false;

  void toggleType(String type) {
    setState(() {
      if (selectedTypes.contains(type)) {
        selectedTypes.remove(type);
      } else {
        selectedTypes.add(type);
      }
    });
  }

  Future<void> generateQuestions() async {
    setState(() => isLoading = true);
    final result = await ApiService.fetchQuestions(
      text: widget.text,
      file: widget.file,
      types: selectedTypes,
      number: widget.numQuestions,
    );
    setState(() {
      questions = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Question Types')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 10,
              children: [
                FilterChip(
                  label: const Text('MCQ'),
                  selected: selectedTypes.contains('mcq'),
                  onSelected: (_) => toggleType('mcq'),
                ),
                FilterChip(
                  label: const Text('Short Answer'),
                  selected: selectedTypes.contains('short_answer'),
                  onSelected: (_) => toggleType('short_answer'),
                ),
                FilterChip(
                  label: const Text('True/False'),
                  selected: selectedTypes.contains('true_false'),
                  onSelected: (_) => toggleType('true_false'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: selectedTypes.isEmpty ? null : generateQuestions,
              child: const Text('Generate Questions'),
            ),
            const SizedBox(height: 20),
            if (isLoading) const CircularProgressIndicator(),
            if (questions.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    final q = questions[index];
                    return Card(
                      child: ListTile(
                        title: Text(q['question']),
                        subtitle: q['type'] == 'mcq'
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(
                                  q['options'].length,
                                  (i) => Text(
                                    '${i + 1}. ${q['options'][i]}',
                                    style: TextStyle(
                                      color: i == q['correct']
                                          ? Colors.green
                                          : null,
                                    ),
                                  ),
                                ),
                              )
                            : q['type'] == 'short_answer'
                                ? Text('Hint: ${q['hint']}')
                                : Text('Answer: ${q['answer']}'),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
