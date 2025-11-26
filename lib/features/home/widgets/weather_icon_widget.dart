import 'package:flutter/material.dart';

class WeatherIconWidget extends StatelessWidget {
  final String iconUrl;

  const WeatherIconWidget({super.key, required this.iconUrl});

  @override
  Widget build(BuildContext context) {
    return Image.network('https:$iconUrl', width: 100, height: 100);
  }
}