import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:flutter_hmw5/data/models/city_model.dart';
import 'package:flutter_hmw5/data/models/weather_model.dart';

class WeatherRepository {
  WeatherRepository() {
    _dio.interceptors.add(TalkerDioLogger());
  }

  final Dio _dio = Dio();

  Future<List<CityModel>> searchCity(String q) async {
    final Response response = await _dio.get(
      'https://nominatim.openstreetmap.org/search',
      queryParameters: {'q': q, 'format': 'json'},
    );
    final List<dynamic> listJson = response.data;
    return listJson.map((json) => CityModel.fromJson(json)).toList();
  }

  Future<WeatherModel> getTemperature(String lat, String lon) async {
    final Response response = await _dio.get(
      'https://api.open-meteo.com/v1/forecast',
      queryParameters: {
        'latitude': lat,
        'longitude': lon,
        'current_weather': true,
      },
    );
    return WeatherModel.fromJson(response.data);
  }
}