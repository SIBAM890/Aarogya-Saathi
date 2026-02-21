import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class AIService {
  Future<Map<String, dynamic>> checkSymptoms(String symptoms, String deviceId) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/ai/symptom-check"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "symptoms": symptoms,
          "deviceId": deviceId,
          "location": {"lat": 20.2961, "lng": 85.8245} // Default for MVP
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body)['data'];
      } else {
        throw Exception("Server Error");
      }
    } catch (e) {
      // Offline fallback logic
      return {
        "analysis": "Currently offline. Please rest and drink water.",
        "severity": "Low",
        "followUpQuestions": ["Do you have a cough?", "How long?"],
        "recommendations": ["Visit clinic if pain persists."]
      };
    }
  }
}
