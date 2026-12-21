import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  static Future<Weather> getWeather(String city) async {
    // 1. Mencari koordinat kota
    final locationUrl = Uri.https(
      'geocoding-api.open-meteo.com',
      '/v1/search',
      {
        'name': city,
        'count': '1',
        'language': 'id',
        'format': 'json',
      },
    );

    final locationResponse = await http.get(locationUrl);

    if (locationResponse.statusCode != 200) {
      throw Exception('Gagal mencari lokasi');
    }

    final locationData = jsonDecode(locationResponse.body);

    if (locationData['results'] == null || locationData['results'].isEmpty) {
      throw Exception('Kota tidak ditemukan');
    }

    final location = locationData['results'][0];
    final latitude = location['latitude'];
    final longitude = location['longitude'];
    final cityName = location['name'];
    final country = location['country'] ?? '';

    // 2. Mengambil data cuaca + daily (sunrise, sunset, kemungkinan hujan)
    final weatherUrl = Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',
      {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current':
        'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
        'daily': 'sunrise,sunset,precipitation_probability_max',
        'timezone': 'auto',
      },
    );

    final weatherResponse = await http.get(weatherUrl);

    if (weatherResponse.statusCode != 200) {
      throw Exception('Gagal mengambil data cuaca');
    }

    final weatherData = jsonDecode(weatherResponse.body);
    final current = weatherData['current'];
    final daily = weatherData['daily'];
    final weatherCode = current['weather_code'];

    // Ambil jam saja dari format ISO (contoh: "2026-12-17T05:35" -> "05:35")
    final String rawSunrise = daily['sunrise'][0];
    final String rawSunset = daily['sunset'][0];
    final String sunriseTime = rawSunrise.split('T').last;
    final String sunsetTime = rawSunset.split('T').last;
    final int rainProb = (daily['precipitation_probability_max'][0] ?? 0) as int;

    return Weather(
      city: cityName,
      country: country,
      temperature: (current['temperature_2m'] as num).toDouble(),
      humidity: current['relative_humidity_2m'],
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      weatherCode: weatherCode,
      description: weatherDescription(weatherCode),
      sunrise: sunriseTime,
      sunset: sunsetTime,
      rainProbability: rainProb,
    );
  }

  static String weatherDescription(int code) {
    if (code == 0) return 'Cerah';
    if (code >= 1 && code <= 3) return 'Berawan';
    if (code >= 51 && code <= 67) return 'Hujan';
    if (code >= 71 && code <= 77) return 'Salju';
    if (code >= 80 && code <= 82) return 'Hujan deras';
    if (code >= 95) return 'Badai petir';
    return 'Kondisi tidak diketahui';
  }
}