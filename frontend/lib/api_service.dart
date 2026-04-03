import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';

class ApiService {
  static const String baseUrl =
      'http://127.0.0.1:8000'; // or use 10.0.2.2 for emulator 127.0.0.1

  static Future<List<dynamic>> fetchQuestions({
    required String text,
    PlatformFile? file,
    required List<String> types,
    required int number,
    bool quizMode = false,
  }) async {
    var uri = Uri.parse('$baseUrl/generate'); // USE ONLY /generate

    var request = http.MultipartRequest('POST', uri);
    request.fields['text'] = text;
    request.fields['types'] = jsonEncode(types);
    request.fields['num_questions'] = number.toString();

    if (quizMode) {
      request.fields['quiz_mode'] = 'true'; // Optional flag if backend uses it
    }

    if (file != null && file.bytes != null) {
      request.files.add(
        http.MultipartFile.fromBytes('file', file.bytes!, filename: file.name),
      );
    }

    var response = await request.send();

    if (response.statusCode == 200) {
      var respStr = await response.stream.bytesToString();
      var json = jsonDecode(respStr);

      if (json is Map && json.containsKey('questions')) {
        return json['questions'] as List<dynamic>;
      } else if (json is List) {
        return json;
      } else {
        throw Exception("Unexpected response format: $json");
      }
    } else {
      throw Exception("Failed to generate questions: ${response.statusCode}");
    }
  }
}
