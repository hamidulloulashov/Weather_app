import 'package:flutter/material.dart';
import 'package:weather_app/data/model/weather_model.dart';

class WeatherForecastWidget extends StatelessWidget {
  final List<ForecastDay> forecast;

  const WeatherForecastWidget({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: List.generate(
          forecast.length > 7 ? 7 : forecast.length,
          (i) => ForecastRow(day: forecast[i], index: i),
        ),
      ),
    );
  }
}
class ForecastRow extends StatelessWidget {
  final ForecastDay day;
  final int index;

  const ForecastRow({super.key, required this.day, required this.index});

  String _getShortDay(String dateStr) {
    DateTime date = DateTime.parse(dateStr);
    List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[date.weekday - 1]} ${date.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        border: index != 0
            ? Border(
                top: BorderSide(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              )
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text(
              index == 0 ? 'Today' : _getShortDay(day.date),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Image.network('https:${day.icon}', width: 35, height: 35),
          const Spacer(),
          Icon(
            Icons.water_drop,
            color: Colors.lightBlueAccent.withOpacity(0.8),
            size: 16,
          ),
          const SizedBox(width: 4),
          SizedBox(
            width: 35,
            child: Text(
              '${day.chanceOfRain}%',
              style: TextStyle(
                color: Colors.lightBlueAccent.withOpacity(0.9),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 20),
          Row(
            children: [
              Text(
                '${day.maxTempC.toStringAsFixed(0)}°',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${day.minTempC.toStringAsFixed(0)}°',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
