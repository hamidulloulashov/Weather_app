import 'package:flutter/material.dart';

class WeatherTemputarureWidget extends StatelessWidget {
  final double tempC;

  const WeatherTemputarureWidget({super.key, required this.tempC});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tempC.toStringAsFixed(0),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 100,
            fontWeight: FontWeight.w200,
            height: 1,
          ),
        ),
        const Text(
          '°C',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }
}
