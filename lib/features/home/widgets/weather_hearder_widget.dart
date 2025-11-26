import 'package:flutter/material.dart';

class WeatherHearderWidget extends StatelessWidget {
  final String cityName;
  final VoidCallback onMenuTap;

  const WeatherHearderWidget({
    super.key,
    required this.cityName,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.white, size: 20),
              const SizedBox(width: 4),
              Text(
                cityName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: onMenuTap,
            icon: const Icon(Icons.dehaze, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }
}