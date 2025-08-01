import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather_model.dart';

class WeatherService {
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String _apiKey = '4de2520dba2c6b1b14f499f741d6b04b';

  Future<WeatherModel> getCurrentWeather(
    double latitude,
    double longitude,
  ) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/weather?lat=$latitude&lon=$longitude&appid=$_apiKey&units=metric',
      );

      print('Fetching weather from: $url'); // Debug log

      final response = await http.get(url);

      print('Response status: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body}'); // Debug log

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(
          'Failed to load weather data: ${errorData['message'] ?? 'Unknown error'}',
        );
      }
    } catch (e) {
      print('Error in getCurrentWeather: $e'); // Debug log
      throw Exception('Network error: $e');
    }
  }

  Future<WeatherModel> getWeatherByCity(String cityName) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/weather?q=$cityName&appid=$_apiKey&units=metric',
      );

      print('Fetching weather for city: $url'); // Debug log

      final response = await http.get(url);

      print('Response status: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body}'); // Debug log

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(
          'Failed to load weather data: ${errorData['message'] ?? 'City not found'}',
        );
      }
    } catch (e) {
      print('Error in getWeatherByCity: $e'); // Debug log
      throw Exception('Network error: $e');
    }
  }
}
