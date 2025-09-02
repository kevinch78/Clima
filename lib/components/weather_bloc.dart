import 'dart:async';

import 'package:stream_controller/services/weather_service.dart';

class WeatherBloc {
  final _controller = StreamController<Map<String, dynamic>>();
  Stream<Map<String, dynamic>> get stream => _controller.stream;

  final WeatherService _service = WeatherService();
  String _defaultCity = "Bogotá";

  WeatherBloc() {
    fetchWeather(_defaultCity);

    Timer.periodic(Duration(seconds: 30), (timer) {
      fetchWeather(_defaultCity);
    });
  }

  void fetchWeather(String city) async {
    try {
      final data = await _service.fetchWeather(city);
      _controller.sink.add(data);
    } catch (e) {
      _controller.sink.addError("Ciudad no encontrada");
    }
  }

  void dispose() {
    _controller.close();
  }
}
