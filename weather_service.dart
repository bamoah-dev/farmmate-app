import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_data.dart';

class WeatherService {
  // Coordinates for Accra, Ghana
  static const double _latitude = 5.6037;
  static const double _longitude = -0.1870;

  Future<WeatherData> fetchWeather() async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$_latitude&longitude=$_longitude'
      '&current_weather=true'
      '&daily=temperature_2m_max,temperature_2m_min,precipitation_sum'
      '&timezone=auto',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return WeatherData.fromJson(jsonData);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}