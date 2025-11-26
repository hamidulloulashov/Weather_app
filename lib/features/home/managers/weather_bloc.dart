import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/data/repository/weather_repository.dart';
import 'package:weather_app/data/weather_prefs.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository repository;
  int _currentTab = 0;

  WeatherBloc(this.repository) : super(WeatherInitial()) {
    on<FetchWeather>(_onFetchWeather);
    on<ChangeTab>(_onChangeTab);
    on<LoadSavedCity>(_onLoadSavedCity);
  }

  Future<void> _onFetchWeather(
    FetchWeather event,
    Emitter<WeatherState> emit,
  ) async {
    emit(WeatherLoading());
    try {
      final weather = await repository.getWeatherForecast(event.city, event.days);
      
      await WeatherPrefs.saveCity(event.city);
      await WeatherPrefs.saveDays(event.days);
      
      emit(WeatherLoaded(weather, currentTab: _currentTab));
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }

  void _onChangeTab(ChangeTab event, Emitter<WeatherState> emit) {
    _currentTab = event.tabIndex;
    if (state is WeatherLoaded) {
      final currentState = state as WeatherLoaded;
      emit(WeatherLoaded(currentState.weather, currentTab: _currentTab));
    }
  }

  Future<void> _onLoadSavedCity(
    LoadSavedCity event,
    Emitter<WeatherState> emit,
  ) async {
    final savedCity = await WeatherPrefs.getSavedCity();
    final savedDays = await WeatherPrefs.getSavedDays();
    
    if (savedCity != null) {
      add(FetchWeather(savedCity, savedDays));
    } else {
      add(const FetchWeather('Paris', 7));
    }
  }
}