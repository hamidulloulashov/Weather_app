import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/data/model/weather_model.dart';

class WeatherRepository {
  static const String _apiKey = '0829e9a2e89044db824123433252511';
  static const String _baseUrl = 'https://api.weatherapi.com/v1';

  Future<WeatherModel> getWeatherForecast(String city, int days) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/forecast.json?key=$_apiKey&q=$city&days=$days&lang=uz',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        throw Exception('Shahar topilmadi');
      }
    } catch (e) {
      throw Exception('Xatolik: $e');
    }
  }
}