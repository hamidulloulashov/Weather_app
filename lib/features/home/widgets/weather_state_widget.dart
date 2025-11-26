import 'package:flutter/material.dart';
import 'package:weather_app/data/model/weather_model.dart';

class WeatherStateWidget extends StatelessWidget {
  final WeatherModel weather;

  const WeatherStateWidget({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          StatColumn(
            icon: Icons.water_drop_outlined,
            label: 'HUMIDITY',
            value: '${weather.humidity}%',
          ),
          Container(
            width: 1,
            height: 50,
            color: Colors.white.withOpacity(0.3),
          ),
          StatColumn(
            icon: Icons.air,
            label: 'WIND',
            value: '${weather.windKph.toStringAsFixed(1)} km/h',
          ),
          Container(
            width: 1,
            height: 50,
            color: Colors.white.withOpacity(0.3),
          ),
          StatColumn(
            icon: Icons.thermostat_outlined,
            label: 'FEELS LIKE',
            value: '${weather.feelslikeC.toStringAsFixed(0)}°',
          ),
        ],
      ),
    );
  }
}
class StatColumn extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const StatColumn({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white.withOpacity(0.9), size: 28),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 11,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}