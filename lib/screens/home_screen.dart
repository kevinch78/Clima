// import 'package:flutter/material.dart';
// import 'package:stream_controller/components/weather_bloc.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final WeatherBloc _bloc = WeatherBloc();
//   final TextEditingController _controller = TextEditingController();

//   @override
//   void dispose() {
//     _bloc.dispose();
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Clima en Tiempo Real")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _controller,
//               decoration: const InputDecoration(
//                 labelText: "Ciudad",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {
//                 final city = _controller.text.trim();
//                 if (city.isNotEmpty) {
//                   _bloc.fetchWeather(city);
//                 }
//               },
//               child: const Text("Buscar Clima"),
//             ),
//             const SizedBox(height: 20),
//             StreamBuilder<Map<String, dynamic>>(
//               stream: _bloc.weatherStream,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Text("Ingresa una ciudad...");
//                 } else if (snapshot.hasError) {
//                   return Text("Error: ${snapshot.error}");
//                 } else if (snapshot.hasData) {
//                   final data = snapshot.data!;
//                   final city = data["name"];
//                   final temp = data["main"]["temp"];
//                   final description = data["weather"][0]["description"];

//                   return Column(
//                     children: [
//                       Text("🌍 Ciudad: $city",
//                           style: const TextStyle(fontSize: 20)),
//                       Text("🌡️ Temp: $temp°C",
//                           style: const TextStyle(fontSize: 20)),
//                       Text("☁️ Estado: $description",
//                           style: const TextStyle(fontSize: 18)),
//                     ],
//                   );
//                 }
//                 return const Text("Sin datos");
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
