import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/home/managers/weather_bloc.dart';
import 'package:weather_app/features/home/managers/weather_event.dart';
import 'package:weather_app/features/home/managers/weather_state.dart';
import 'package:weather_app/features/home/pages/detail_page.dart';
import 'package:weather_app/features/home/widgets/weather_content_widget.dart';
import 'package:weather_app/features/home/widgets/weather_eror_view_widget.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(const LoadSavedCity());
  }

  void _refreshWeather() {
    final state = context.read<WeatherBloc>().state;
    if (state is WeatherLoaded) {
      context.read<WeatherBloc>().add(FetchWeather(state.weather.cityName, 7));
    }
  }

  void _navigateToDetailPage() async {
    final weatherBloc = context.read<WeatherBloc>();
    
    await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            BlocProvider<WeatherBloc>.value(
          value: weatherBloc,
          child: const DetailPage(),
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          return Container(
            decoration: _buildBackground(state),
            child: SafeArea(child: _buildContent(state)),
          );
        },
      ),
    );
  }

  BoxDecoration _buildBackground(WeatherState state) {
    if (state is WeatherLoaded) {
      return BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(_getWeatherBg(state.weather.condition)),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.4),
            BlendMode.darken,
          ),
        ),
      );
    }
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF1e3c72), Color(0xFF2a5298)],
      ),
    );
  }

  Widget _buildContent(WeatherState state) {
    if (state is WeatherLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }
    if (state is WeatherError) {
      return WeatherErorViewWidget(
        message: state.message,
        onRefresh: _refreshWeather,
      );
    }
    if (state is WeatherLoaded) {
      return RefreshIndicator(
        onRefresh: () async => _refreshWeather(),
        color: Colors.blue,
        child: WeatherContentWidget(
          weather: state.weather,
          onMenuTap: _navigateToDetailPage,
        ),
      );
    }
    return const SizedBox();
  }

  String _getWeatherBg(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains('clear') || condition.contains('sunny')) {
      return 'https://images.unsplash.com/photo-1601297183305-6df142704ea2?w=800';
    } else if (condition.contains('cloud')) {
      return 'https://images.unsplash.com/photo-1513002749550-c59d786b8e6c?w=800';
    } else if (condition.contains('rain') || condition.contains('drizzle')) {
      return 'https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?w=800';
    } else if (condition.contains('thunder') || condition.contains('storm')) {
      return 'https://images.unsplash.com/photo-1605727216801-e27ce1d0cc28?w=800';
    } else if (condition.contains('snow')) {
      return 'https://images.unsplash.com/photo-1478265409131-1f65c88f965c?w=800';
    }
    return 'https://images.unsplash.com/photo-1601297183305-6df142704ea2?w=800';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}