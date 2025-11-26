import 'package:equatable/equatable.dart';

abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object> get props => [];
}

class FetchWeather extends WeatherEvent {
  final String city;
  final int days;

  const FetchWeather(this.city, this.days);

  @override
  List<Object> get props => [city, days];
}

class ChangeTab extends WeatherEvent {
  final int tabIndex;

  const ChangeTab(this.tabIndex);

  @override
  List<Object> get props => [tabIndex];
}

class LoadSavedCity extends WeatherEvent {
  const LoadSavedCity();
}