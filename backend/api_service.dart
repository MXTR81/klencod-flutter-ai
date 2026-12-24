
import 'dart:convert';
import 'package:http/http.dart' as http;

class NXTRApiService {
  final String apiUrl;
  final String apiKey;
  final String model;

  NXTRApiService({
    required this.apiUrl,
    required this.apiKey,
    required this.model,
  });

  Future<String> sendMessage(
    List<Map<String, dynamic>> messages,
  ) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode({
        'model': model,
        'messages': messages,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('خطأ في الاتصال: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    return data['choices'][0]['message']['content'];
  }
}
