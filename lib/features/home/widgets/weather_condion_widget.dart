import 'package:flutter/material.dart';

class WeatherCondionWidget extends StatelessWidget {
  final String condition;

  const WeatherCondionWidget({super.key, required this.condition});

  @override
  Widget build(BuildContext context) {
    return Text(
      condition,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 32,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}