// import 'package:flutter/material.dart';
// import 'package:weahter/weather_serivce.dart'; 
// class MyWidget extends StatefulWidget {
//   const MyWidget({super.key});

//   @override
//   State<MyWidget> createState() => _MyWidgetState();
// }

// class _MyWidgetState extends State<MyWidget> {
//   final TextEditingController controller = TextEditingController();
//   String city = 'Kathmandu';
//   String weather = '';
//   double temp = 0;
// @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getWeather(city);
//   }
//   Future<void> getWeather(String cityname) async {
//     final data = await WeatherSerivce.getWeather(cityname);
//     if (data != null) {
//       setState(() {
//         city = data['name'];
//         weather = data['weather'][0]['main'];
//         temp = data['main']['temp'];
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
    
//     return Scaffold(
      
//       backgroundColor: Colors.transparent,
//       body: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(20),
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xff0f2027), Color(0xff203a43), Color(0xff2c5364)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Search Bar
//             TextFormField(
//               controller: controller,
//               style: const TextStyle(color: Colors.white),
//               decoration: InputDecoration(
//                 hintText: 'Search city',
//                 hintStyle: const TextStyle(color: Colors.white70),
//                 filled: true,
//                 fillColor: Colors.white.withOpacity(0.1),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(25),
//                   borderSide: BorderSide.none,
//                 ),
//                 suffixIcon: IconButton(
//                   onPressed: () => getWeather(controller.text),
//                   icon: const Icon(Icons.search, color: Colors.white),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 40),

//             // City Name
//             Text(
//               city,
//               style: const TextStyle(
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//                 letterSpacing: 2,
//               ),
//             ),
//             const SizedBox(height: 10),

//             Text(
//               weather,
//               style: const TextStyle(
//                 fontSize: 22,
//                 color: Colors.white70,
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//             const SizedBox(height: 20),

//             Container(
//               padding: const EdgeInsets.all(30),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(30),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.3),
//                     blurRadius: 20,
//                     offset: const Offset(0, 10),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   Text(
//                     '${temp.toStringAsFixed(1)}°C',
//                     style: const TextStyle(
//                       fontSize: 50,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   const Icon(Icons.wb_sunny, color: Colors.yellow, size: 40),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
