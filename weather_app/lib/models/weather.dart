class Weather {
  final String city;
  final String country;
  final double temperature;
  final int humidity;
  final double windSpeed;
  final int weatherCode;
  final String description;
  final String sunrise;
  final String sunset;
  final int rainProbability;

  Weather({
    required this.city,
    required this.country,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
    required this.description,
    required this.sunrise,
    required this.sunset,
    required this.rainProbability,
  });
}