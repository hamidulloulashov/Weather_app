import 'package:flutter/material.dart';
import 'package:weather_app/data/model/weather_model.dart';
import 'package:weather_app/features/home/widgets/weather_condion_widget.dart';
import 'package:weather_app/features/home/widgets/weather_datime_widget.dart';
import 'package:weather_app/features/home/widgets/weather_forecast_widget.dart';
import 'package:weather_app/features/home/widgets/weather_hearder_widget.dart';
import 'package:weather_app/features/home/widgets/weather_icon_widget.dart';
import 'package:weather_app/features/home/widgets/weather_state_widget.dart';
import 'package:weather_app/features/home/widgets/weather_temputarure_widget.dart';

class WeatherContentWidget extends StatelessWidget {
  final WeatherModel weather;
  final VoidCallback onMenuTap;

  const WeatherContentWidget({
    super.key,
    required this.weather,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          WeatherHearderWidget(cityName: weather.cityName, onMenuTap: onMenuTap),
          const SizedBox(height: 10),
          WeatherDatimeWidget(now: now),
          const SizedBox(height: 40),
          WeatherIconWidget(iconUrl: weather.icon),
          const SizedBox(height: 20),
          WeatherCondionWidget(condition: weather.condition),
          const SizedBox(height: 10),
          WeatherTemputarureWidget(tempC: weather.tempC),
          const SizedBox(height: 40),
          WeatherStateWidget(weather: weather),
          const SizedBox(height: 50),
          WeatherForecastWidget(forecast: weather.forecast),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}