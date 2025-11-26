import 'package:flutter/material.dart';

class PlaceCityWidget extends StatelessWidget {
  final String city;
  final VoidCallback onTap;

  const PlaceCityWidget({
    super.key,
    required this.city,
    required this.onTap,
  });

  static const Map<String, Map<String, dynamic>> _cityData = {
    'London': {
      'condition': 'Clouds',
      'temp': '16',
      'humidity': 65,
      'wind': 4.7,
      'icon': '//cdn.weatherapi.com/weather/64x64/day/116.png',
    },
    'New York': {
      'condition': 'Thunderstorm',
      'temp': '25',
      'humidity': 34,
      'wind': 9.2,
      'icon': '//cdn.weatherapi.com/weather/64x64/day/200.png',
    },
    'Paris': {
      'condition': 'Clear',
      'temp': '24',
      'humidity': 56,
      'wind': 6.6,
      'icon': '//cdn.weatherapi.com/weather/64x64/day/113.png',
    },
  };

  @override
  Widget build(BuildContext context) {
    final data = _cityData[city] ?? _cityData['Paris']!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF6B4E7E).withOpacity(0.6),
              const Color(0xFF4A2C5E).withOpacity(0.6),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        city,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        data['condition'],
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Image.network(
                  'https:${data['icon']}',
                  width: 55,
                  height: 55,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.cloud,
                      color: Colors.white,
                      size: 55,
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Humidity ${data['humidity']}%',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Wind ${data['wind']} km/h',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${data['temp']}°C',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
