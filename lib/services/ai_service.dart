import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String apiKey = "API_KEY_BURAYA_GELECEK";

  static Future<String> sendMessage(String message) async {
    final url = Uri.parse(
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash:generateContent?key=$apiKeyq",
    );

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": message},
            ],
          },
        ],
      }),
    );

    print("Status: ${response.statusCode}");
    print(response.body);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["candidates"][0]["content"]["parts"][0]["text"];
    }

    return "Hata: ${response.statusCode}";
  }
}
