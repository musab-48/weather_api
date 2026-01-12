import 'package:flutter/material.dart';

class WeatherCard extends StatelessWidget {
  final Map<String, dynamic> weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final temp = weather["main"]["temp"];
    final city = weather["name"];
    final country = weather["sys"]["country"];
    final condition = weather["weather"][0]["main"];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text("$city, $country",
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(
            "$temp°C",
            style: const TextStyle(
                fontSize: 48, fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 5),
          Text(condition,
              style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}
