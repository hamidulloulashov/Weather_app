import 'package:equatable/equatable.dart';
class WeatherModel extends Equatable {
  final String cityName;
  final String region;
  final String country;
  final double tempC;
  final String condition;
  final String icon;
  final int humidity;
  final double windKph;
  final String windDir;
  final double feelslikeC;
  final List<ForecastDay> forecast;

  const WeatherModel({
    required this.cityName,
    required this.region,
    required this.country,
    required this.tempC,
    required this.condition,
    required this.icon,
    required this.humidity,
    required this.windKph,
    required this.windDir,
    required this.feelslikeC,
    required this.forecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    List<ForecastDay> forecastList = [];
    if (json['forecast'] != null && json['forecast']['forecastday'] != null) {
      for (var day in json['forecast']['forecastday']) {
        forecastList.add(ForecastDay.fromJson(day));
      }
    }

    return WeatherModel(
      cityName: json['location']['name'],
      region: json['location']['region'],
      country: json['location']['country'],
      tempC: json['current']['temp_c'].toDouble(),
      condition: json['current']['condition']['text'],
      icon: json['current']['condition']['icon'],
      humidity: json['current']['humidity'],
      windKph: json['current']['wind_kph'].toDouble(),
      windDir: json['current']['wind_dir'],
      feelslikeC: json['current']['feelslike_c'].toDouble(),
      forecast: forecastList,
    );
  }

  @override
  List<Object?> get props => [
        cityName,
        region,
        country,
        tempC,
        condition,
        icon,
        humidity,
        windKph,
        windDir,
        feelslikeC,
        forecast,
      ];
}

class ForecastDay extends Equatable {
  final String date;
  final double maxTempC;
  final double minTempC;
  final double avgTempC;
  final String condition;
  final String icon;
  final int chanceOfRain;
  final double maxWindKph;
  final int avgHumidity;

  const ForecastDay({
    required this.date,
    required this.maxTempC,
    required this.minTempC,
    required this.avgTempC,
    required this.condition,
    required this.icon,
    required this.chanceOfRain,
    required this.maxWindKph,
    required this.avgHumidity,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    return ForecastDay(
      date: json['date'],
      maxTempC: json['day']['maxtemp_c'].toDouble(),
      minTempC: json['day']['mintemp_c'].toDouble(),
      avgTempC: json['day']['avgtemp_c'].toDouble(),
      condition: json['day']['condition']['text'],
      icon: json['day']['condition']['icon'],
      chanceOfRain: json['day']['daily_chance_of_rain'],
      maxWindKph: json['day']['maxwind_kph'].toDouble(),
      avgHumidity: json['day']['avghumidity'],
    );
  }

  @override
  List<Object?> get props => [
        date,
        maxTempC,
        minTempC,
        avgTempC,
        condition,
        icon,
        chanceOfRain,
        maxWindKph,
        avgHumidity,
      ];
}