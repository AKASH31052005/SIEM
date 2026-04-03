import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'quiz_mode_screen.dart';
import 'quiz_type_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _numController = TextEditingController(text: '5');
  PlatformFile? _selectedFile;

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
      withData: true,
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _selectedFile = result.files.first;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz & Question Generator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            TextField(
              controller: _textController,
              maxLines: 6,
              decoration: const InputDecoration(
                labelText: 'Enter text content',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _pickFile,
              icon: const Icon(Icons.upload_file),
              label: const Text('Upload PDF or DOCX'),
            ),
            if (_selectedFile != null) ...[
              const SizedBox(height: 8),
              Text('Selected file: ${_selectedFile!.name}'),
            ],
            const SizedBox(height: 10),
            TextField(
              controller: _numController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Number of questions',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizTypeScreen(
                      text: _textController.text,
                      file: _selectedFile,
                      numQuestions: int.tryParse(_numController.text) ?? 5,
                    ),
                  ),
                );
              },
              child: const Text('Generate Questions'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizModeScreen(
                      text: _textController.text,
                      file: _selectedFile,
                      numQuestions: int.tryParse(_numController.text) ?? 5,
                    ),
                  ),
                );
              },
              child: const Text('Generate Quiz (MCQs)'),
            ),
          ],
        ),
      ),
    );
  }
}
