import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class FilePickerCard extends StatelessWidget {
  final PlatformFile? file;

  const FilePickerCard({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    if (file == null) return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.only(top: 10),
      child: ListTile(
        leading: const Icon(Icons.insert_drive_file),
        title: Text(file!.name),
        subtitle: Text("${(file!.size / 1024).toStringAsFixed(2)} KB"),
      ),
    );
  }
}
