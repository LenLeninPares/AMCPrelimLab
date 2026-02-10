import 'dart:convert';
import 'package:http/http.dart' as http;

// matik Magz eto yung storation ng GEMINI AI
class GeminiService {
  static const String apiKey = 'AIzaSyBdyzqZDGbN5XQHvf9mIXDZV2y5UZjHNP8';  // ← Replace with your actual API key!
  static const String apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-lite:generateContent';

  // pag nag send ka ng message
  // nagbu-build (o nagtatayo) ng isang JSON structure
  // (payload) na gagamitin para mag-send ng request
  // sa Gemini API
  static Future<String> sendMessage(String message, {String systemPrompt = ''}) async {
    try {
      final Map<String, dynamic> requestBody = {
        'contents': [
          {
            'parts': [{'text': message}]
          }
        ]
      };

      // Add system prompt if provided
      // Adds chatbot's specialized instructions
      // Example: "only answer Python questions".
      // babase tayo sa chatbot prompt ko bilang response ng chatbot
      if (systemPrompt.isNotEmpty) {
        requestBody['systemInstruction'] = {
          'parts': [{'text': systemPrompt}]
        };
      }

      // pag nag chat ka mag sesend ng request sa Gemini APIKEY na kinuha natin
      // wait 0 await a http.post
      final response = await http.post(
        Uri.parse('$apiUrl?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      // nagpoproseso ng response mula sa  AI's text sa nested JSON structure
      // Ang 200 ay standard HTTP status code na ibig sabihin "OK" o "Successful"
      // ito ay part ng HTTP protocol na ginagamit ng lahat ng web APIs.
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'];
      } else {
        return 'Error: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      return 'Network Error: $e';
    }
  }
}


