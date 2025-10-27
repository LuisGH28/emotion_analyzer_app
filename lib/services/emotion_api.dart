import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class EmotionApi {
  static const String baseUrl = "http://127.0.0.1:8000";

  static Future<Map<String, dynamic>?> analyzeEmotion(File image) async {
    final uri = Uri.parse('$baseUrl/analyze_emotion');
    final request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('file', image.path));

    final response = await request.send();
    final resData = await http.Response.fromStream(response);

    if (resData.statusCode == 200) {
      return jsonDecode(resData.body);
    } else {
      print("Error ${resData.statusCode}: ${resData.body}");
      return null;
    }
  }
}
