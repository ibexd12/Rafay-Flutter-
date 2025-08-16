import 'package:http/http.dart' as http;

class NetworkUtils {
  static Future<String> getPublicIP() async {
    try {
      final response = await http.get(Uri.parse('https://api.ipify.org'));
      if (response.statusCode == 200) {
        return response.body.trim();
      } else {
        return "Unknown IP";
      }
    } catch (e) {
      return "Error getting IP";
    }
  }
}
