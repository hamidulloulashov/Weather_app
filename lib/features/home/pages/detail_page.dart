import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/home/managers/weather_bloc.dart';
import 'package:weather_app/features/home/managers/weather_event.dart';
import 'package:weather_app/features/home/managers/weather_state.dart';
import 'package:weather_app/features/home/widgets/detail_header_widget.dart';
import 'package:weather_app/features/home/widgets/save_location_widget.dart';
import 'package:weather_app/features/home/widgets/search_location_widget.dart';
class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final TextEditingController _controller = TextEditingController();
  final List<String> savedCities = ['Paris', 'London', 'New York'];

  void _searchWeather(String city) {
    if (!mounted) return;
    
    context.read<WeatherBloc>().add(FetchWeather(city, 7));
    
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (dialogContext) => SearchLocationWidget(
        controller: _controller,
        onSearch: (city) {
          Navigator.pop(dialogContext);
          _searchWeather(city);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4A2C5E),
      body: SafeArea(
        child: Column(
          children: [
            DetailHeaderWidget(
              onBackPressed: _goBack,
              onSearchPressed: _showSearchDialog,
            ),
            Expanded(
              child: BlocBuilder<WeatherBloc, WeatherState>(
                builder: (context, state) {
                  if (state is WeatherLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    );
                  } else if (state is WeatherLoaded) {
                    return SaveLocationWidget(
                      currentWeather: state.weather,
                      savedCities: savedCities,
                      onCityTap: _searchWeather,
                      onAddNewTap: _showSearchDialog,
                      onCurrentWeatherTap: _goBack,
                    );
                  } else if (state is WeatherError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
