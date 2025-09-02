import 'package:flutter/material.dart';
import 'package:stream_controller/components/weather_bloc.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clima en Tiempo Real',
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherBloc _bloc = WeatherBloc();

  @override
  void dispose() {
    _bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Clima en Tiempo Real")),
      body: Center(
        child: StreamBuilder<Map<String, dynamic>>(
          stream: _bloc.stream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text("Error: ${snapshot.error}");
            }
            if (!snapshot.hasData) {
              return const CircularProgressIndicator();
            }

            final weather = snapshot.data!;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  weather["name"],
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Text(
                  "${weather["main"]["temp"]}°C",
                  style: const TextStyle(fontSize: 40),
                ),
                Text(
                  weather["weather"][0]["description"],
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 20),
                Text("Humedad: ${weather["main"]["humidity"]}%"),
              ],
            );
          },
        ),
      ),
    );
  }
}
