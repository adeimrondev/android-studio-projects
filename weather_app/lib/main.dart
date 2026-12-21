import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'models/weather.dart';
import 'services/weather_service.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.dark,
      ),
      home: WeatherPage(
        isDarkMode: isDarkMode,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}

class WeatherPage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const WeatherPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController cityController =
  TextEditingController(text: 'Kuningan');

  late Future<Weather> weatherFuture;

  @override
  void initState() {
    super.initState();
    weatherFuture = WeatherService.getWeather('Kuningan');
  }

  void searchWeather() {
    final city = cityController.text.trim();
    if (city.isEmpty) return;

    setState(() {
      weatherFuture = WeatherService.getWeather(city);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            tooltip: widget.isDarkMode ? 'Light Mode' : 'Dark Mode',
            icon: Icon(
              widget.isDarkMode
                  ? CupertinoIcons.sun_max_fill
                  : CupertinoIcons.moon_fill,
            ),
          ),
          IconButton(
            onPressed: searchWeather,
            icon: const Icon(CupertinoIcons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // SEARCH
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: cityController,
                    decoration: InputDecoration(
                      hintText: 'Masukkan nama kota',
                      prefixIcon: const Icon(CupertinoIcons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onSubmitted: (_) => searchWeather(),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: searchWeather,
                  icon: const Icon(
                    CupertinoIcons.arrow_right_circle_fill,
                    size: 40,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            Expanded(
              child: FutureBuilder<Weather>(
                future: weatherFuture,
                builder: (context, snapshot) {
                  // LOADING
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 15),
                          Text('Mengambil data cuaca...'),
                        ],
                      ),
                    );
                  }

                  // ERROR
                  if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            CupertinoIcons.exclamationmark_triangle,
                            size: 60,
                          ),
                          const SizedBox(height: 15),
                          Text(
                            snapshot.error.toString(),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  // DATA
                  final weather = snapshot.data!;
                  return WeatherContent(weather: weather);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherContent extends StatelessWidget {
  final Weather weather;

  const WeatherContent({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // LOCATION
          const Icon(CupertinoIcons.location_fill, size: 22),
          const SizedBox(height: 8),
          Text(
            '${weather.city}, ${weather.country}',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          // WEATHER CARD
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xff4facfe),
                  Color(0xff00c6fb),
                ],
              ),
            ),
            child: Column(
              children: [
                Icon(
                  weatherIcon(weather.weatherCode),
                  size: 85,
                  color: Colors.white,
                ),
                const SizedBox(height: 15),
                Text(
                  '${weather.temperature.toStringAsFixed(1)}°C',
                  style: const TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  weather.description,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // INFORMATION BARIS 1
          Row(
            children: [
              Expanded(
                child: WeatherInfoCard(
                  icon: CupertinoIcons.drop_fill,
                  title: 'Kelembapan',
                  value: '${weather.humidity}%',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: WeatherInfoCard(
                  icon: CupertinoIcons.wind,
                  title: 'Angin',
                  value: '${weather.windSpeed.toStringAsFixed(1)} km/h',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // INFORMATION BARIS 2 (KEMUNGKINAN HUJAN, SUNRISE, SUNSET)
          Row(
            children: [
              Expanded(
                child: WeatherInfoCard(
                  icon: CupertinoIcons.cloud_rain_fill,
                  title: 'Peluang Hujan',
                  value: '${weather.rainProbability}%',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: WeatherInfoCard(
                  icon: CupertinoIcons.sunrise_fill,
                  title: 'Sunrise',
                  value: weather.sunrise,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: WeatherInfoCard(
                  icon: CupertinoIcons.sunset_fill,
                  title: 'Sunset',
                  value: weather.sunset,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

IconData weatherIcon(int code) {
  if (code == 0) return CupertinoIcons.sun_max_fill;
  if (code >= 1 && code <= 3) return CupertinoIcons.cloud_sun_fill;
  if (code >= 51 && code <= 67) return CupertinoIcons.cloud_rain_fill;
  if (code >= 71 && code <= 77) return CupertinoIcons.snow;
  if (code >= 80 && code <= 82) return CupertinoIcons.cloud_heavyrain_fill;
  if (code >= 95) return CupertinoIcons.cloud_bolt_rain_fill;
  return CupertinoIcons.cloud_fill;
}

class WeatherInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const WeatherInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}