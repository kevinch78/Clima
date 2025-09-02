import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "f064eeca0cbeb193855d1f752bd5cae9"; 

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric&lang=es";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Error al obtener el clima");
    }
  }
}
