import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:projetclasse/menu/drawer.widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MeteoPage extends StatefulWidget {
  @override
  _MeteoPageState createState() => _MeteoPageState();
}

class _MeteoPageState extends State<MeteoPage> {
  late SharedPreferences prefs;
  String city = 'Sfax';
  Map<String, dynamic>? weatherData;
  bool isLoading = false;
  final TextEditingController _controller = TextEditingController();

  final String apiKey = 'a83b7ace419a14be998301092f9e5f28'; // your OpenWeatherMap key

  @override
  void initState() {
    super.initState();
    _initPrefs();
  }

  Future<void> _initPrefs() async {
    prefs = await SharedPreferences.getInstance();
    String? savedCity = prefs.getString('selectedCity');
    if (savedCity != null) city = savedCity;
    _controller.text = city;
    fetchWeather(city);
  }

  Future<void> fetchWeather(String cityName) async {
    if (cityName.trim().isEmpty) return;
    setState(() => isLoading = true);

    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric&lang=fr');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        setState(() {
          weatherData = jsonDecode(response.body);
          city = cityName;
          prefs.setString('selectedCity', city);
          isLoading = false;
        });
      } else {
        setState(() {
          weatherData = null;
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ville introuvable 😕')),
        );
      }
    } catch (e) {
      debugPrint('Erreur: $e');
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erreur réseau')),
      );
    }
  }

  IconData getWeatherIcon(String main) {
    switch (main.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny_rounded;
      case 'clouds':
        return Icons.cloud_queue_rounded;
      case 'rain':
        return Icons.umbrella_rounded;
      case 'snow':
        return Icons.ac_unit_rounded;
      case 'thunderstorm':
        return Icons.bolt_rounded;
      default:
        return Icons.wb_cloudy_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: const Text(
          'Météo',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1976D2),
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1976D2), Color(0xFF64B5F6)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // 🔹 Search bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          style: const TextStyle(color: Colors.white, fontSize: 18),
                          decoration: const InputDecoration(
                            hintText: 'Entrez une ville...',
                            hintStyle: TextStyle(color: Colors.white70),
                            border: InputBorder.none,
                          ),
                          onSubmitted: (value) => fetchWeather(value),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.search, color: Colors.white),
                        onPressed: () => fetchWeather(_controller.text),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                if (isLoading)
                  const CircularProgressIndicator(color: Colors.white)
                else if (weatherData != null)
                  _buildWeatherContent(weatherData!)
                else
                  const Text(
                    'Recherchez une ville pour voir la météo 🌤️',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherContent(Map<String, dynamic> data) {
    final main = data['weather'][0]['main'];
    final description = data['weather'][0]['description'];
    final temp = data['main']['temp'].toDouble().toStringAsFixed(1);
    final humidity = data['main']['humidity'].toString();
    final wind = data['wind']['speed'].toString();
    final pressure = data['main']['pressure'].toString();

    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.25),
            boxShadow: [
              BoxShadow(
                color: Colors.white24,
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(
            getWeatherIcon(main),
            size: 110,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 25),
        Text(
          '$temp°',
          style: const TextStyle(
            fontSize: 90,
            fontWeight: FontWeight.w300,
            color: Colors.white,
          ),
        ),
        Text(
          description[0].toUpperCase() + description.substring(1),
          style: const TextStyle(
            fontSize: 26,
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 50),
        // 🔹 Weather Details
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.white24,
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              _buildWeatherDetail(Icons.water_drop, 'Humidité', '$humidity%'),
              const Divider(color: Colors.white30, height: 25),
              _buildWeatherDetail(Icons.air, 'Vent', '$wind km/h'),
              const Divider(color: Colors.white30, height: 25),
              _buildWeatherDetail(Icons.compress, 'Pression', '$pressure hPa'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWeatherDetail(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
