import 'package:flutter/material.dart';
import 'package:weather_app/data/model/weather_model.dart';
import 'package:weather_app/features/home/widgets/add_place_city_widget.dart';
import 'package:weather_app/features/home/widgets/current_place_widget.dart';
import 'package:weather_app/features/home/widgets/place_city_widget.dart';

class SaveLocationWidget extends StatelessWidget {
  final WeatherModel currentWeather;
  final List<String> savedCities;
  final Function(String) onCityTap;
  final VoidCallback onAddNewTap;
  final VoidCallback onCurrentWeatherTap;

  const SaveLocationWidget({
    super.key,
    required this.currentWeather,
    required this.savedCities,
    required this.onCityTap,
    required this.onAddNewTap,
    required this.onCurrentWeatherTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          CurrentPlaceWidget(
            weather: currentWeather,
            onTap: onCurrentWeatherTap,
          ),
          
          const SizedBox(height: 16),
          
          ...savedCities
              .where((city) => 
                  city.toLowerCase() != currentWeather.cityName.toLowerCase())
              .map((city) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: PlaceCityWidget(
                      city: city,
                      onTap: () => onCityTap(city),
                    ),
                  )),
          
          const SizedBox(height: 8),
          
          AddPlaceCityWidget(onPressed: onAddNewTap),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}