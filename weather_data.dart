class WeatherData {
  final double currentTemp;
  final String condition;
  final double maxTemp;
  final double minTemp;
  final double precipitation;

  WeatherData({
    required this.currentTemp,
    required this.condition,
    required this.maxTemp,
    required this.minTemp,
    required this.precipitation,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final current = json['current_weather'];
    final daily = json['daily'];

    return WeatherData(
      currentTemp: (current['temperature'] as num).toDouble(),
      condition: _mapWeatherCode(current['weathercode'] as int),
      maxTemp: (daily['temperature_2m_max'][0] as num).toDouble(),
      minTemp: (daily['temperature_2m_min'][0] as num).toDouble(),
      precipitation: (daily['precipitation_sum'][0] as num).toDouble(),
    );
  }

  static String _mapWeatherCode(int code) {
    if (code == 0) return 'Clear sky';
    if (code <= 3) return 'Partly cloudy';
    if (code <= 48) return 'Foggy';
    if (code <= 67) return 'Rainy';
    if (code <= 82) return 'Rain showers';
    if (code <= 99) return 'Thunderstorm';
    return 'Unknown';
  }
}