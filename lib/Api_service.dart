import 'dart:convert';
import 'package:http/http.dart' as http;
 
class ApiService {
  static Future<Map<String, dynamic>> getRandomMeme() async {
    // Example using Imgflip API
    final response = await http.get(Uri.parse('https://api.imgflip.com/get_memes'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final memes = data['data']['memes'] as List;
      final randomMeme = memes[(memes.length * (DateTime.now().millisecond / 1000)).toInt() % memes.length];

      return {
        'url': randomMeme['url'],
        'topText': 'RANDOM MEME!',
        'bottomText': '😂🔥',
      };
    } else {
      throw Exception('Failed to load meme');
    }
  }
}
