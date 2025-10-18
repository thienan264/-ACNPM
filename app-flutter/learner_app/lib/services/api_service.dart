import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<Map<String, dynamic>>> fetchTopics() async {
    final response = await http.get(
      Uri.parse("http://192.168.1.185:8080/vocab/topics"), // Android emulator
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception("Failed to load topics");
    }
  }

  static Future<List<Map<String, dynamic>>> fetchVocabByTopic(
    int topicId,
  ) async {
    final response = await http.get(
      Uri.parse("http://192.168.1.185:8080/vocab/by-topic/$topicId"),
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception("Failed to load vocab for topic $topicId");
    }
  }

  static Future<List<Map<String, dynamic>>> fetchQuiz(int topicId) async {
    final res = await http.get(
      Uri.parse("http://192.168.1.185:8080/vocab/quiz?topic_id=$topicId"),
    );
    if (res.statusCode == 200) {
      return List<Map<String, dynamic>>.from(jsonDecode(res.body));
    }
    throw Exception("Failed to load quiz");
  }

  static Future<void> submitQuiz(
    int topicId,
    int score,
    List<Map<String, dynamic>> detail,
  ) async {
    final body = {
      "user_id": 1,
      "topic_id": topicId,
      "score": score,
      "detail": detail,
    };
    await http.post(
      Uri.parse("http://192.168.1.185:8080/vocab/submit"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );
  }
}
