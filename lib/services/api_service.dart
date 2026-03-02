import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.93.139.254:5000";

  static Future<String> predictExercise(List<double> features) async {
    try {
      final url = Uri.parse("$baseUrl/predict");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "features": features,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["prediction"];
      } else {
        return "Server Error";
      }
    } catch (e) {
      return "Connection Error";
    }
  }
}