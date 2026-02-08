import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Ensure you use your real Pixels API key here
  static const String _apiKey = 'LdvacTEE7ROEh5xLuVaSntsCdOlTSjZsvc5vZjPGe2Kbx2XdPVSJN2Un';

  static Future<List<Map<String, dynamic>>> fetchDynamicFeed() async {
    try {
      // Add a 5-second timeout to the network call
      final response = await http.get(
        Uri.parse('https://api.pexels.com/videos/popular?per_page=10'),
        headers: {'Authorization': _apiKey},
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        // ... your parsing code ...
      }
      return _getFallbackData(); // Return fallback if status is not 200
    } catch (e) {
      print("Feed Error: $e");
      return _getFallbackData(); // Return fallback immediately on error/timeout
    }
  }

  static List<Map<String, dynamic>> _getFallbackData() {
    return [
      {
        "user": "DeepFlow_Official",
        "avatar": "https://images.pexels.com/users/avatars/26735/steve-johnson-207.jpeg?w=256",
        "media": "https://videos.pexels.com/video-files/3129957/3129957-uhd_2560_1440_25fps.mp4",
        "type": "video",
        "thumbnail": "https://images.pexels.com/photos/3129957/pexels-photo-3129957.jpeg"
      },
      {
        "user": "Neural_Nexus",
        "avatar": "https://images.pexels.com/users/avatars/42345/pixabay-268.png?w=256",
        "media": "https://images.pexels.com/photos/373543/pexels-photo-373543.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
        "type": "image",
        "thumbnail": "https://images.pexels.com/photos/373543/pexels-photo-373543.jpeg"
      }
    ];
  }
}