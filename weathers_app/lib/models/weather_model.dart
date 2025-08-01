class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final String icon;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final DateTime dateTime;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.dateTime,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    try {
      return WeatherModel(
        cityName: json['name'] ?? 'Unknown',
        temperature: (json['main']['temp'] ?? 0).toDouble(),
        description: json['weather'][0]['description'] ?? 'No description',
        icon: json['weather'][0]['icon'] ?? '01d',
        feelsLike: (json['main']['feels_like'] ?? 0).toDouble(),
        humidity: (json['main']['humidity'] ?? 0).toInt(),
        windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
        dateTime: DateTime.now(),
      );
    } catch (e) {
      print('Error parsing weather data: $e');
      print('JSON data: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'temperature': temperature,
      'description': description,
      'icon': icon,
      'feelsLike': feelsLike,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'dateTime': dateTime.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'WeatherModel(cityName: $cityName, temperature: $temperature, description: $description)';
  }
}
