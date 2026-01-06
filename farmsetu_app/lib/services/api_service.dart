import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "http://192.168.1.8:5000/predict"; // ← your Flask IP

  Future<Map<String, dynamic>> getRecommendations({
    required String crop,
    required String state,
    required String season,
    required double rainfall,
  }) async {
    final url = Uri.parse("$baseUrl/predict");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "Crop": crop,
        "State": state,
        "Season": season,
        "Annual_Rainfall": rainfall
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to get prediction: ${response.statusCode}");
    }
  }
}
