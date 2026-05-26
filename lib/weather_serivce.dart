// import 'package:flutter/cupertino.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class WeatherSerivce {
//   static const String apiKey = '58e7860ba5e6db77dc6eac9987bb38d3';

//   static Future<Map<String, dynamic>?> getWeather(String cityname) async {
//     try {
//       final uri =
//           'https://api.openweathermap.org/data/2.5/weather?q=$cityname&appid=$apiKey&units=metric';
//       final response = await http.get(Uri.parse(uri));

//       if (response.statusCode == 200) {
//         debugPrint(response.body); 
//         return jsonDecode(response.body); 
//       } else {
//         debugPrint('API error: ${response.statusCode}');
//         return null;
//       }
//     } catch (e) {
//       debugPrint('API fetch failed: $e');
//       return null;
//     }
//   }
// }
