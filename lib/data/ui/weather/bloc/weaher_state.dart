part of 'weather_bloc.dart';

@immutable
sealed class WeatherState {}

final class WeatherInitial extends WeatherState{}
final class LoadingWeatherState extends WeatherState{}
final class LoadedWeatherState extends WeatherState{
  final WeatherModel weatherModel;

  LoadedWeatherState({required this.weatherModel});

}
final class ErrorWeatherState extends WeatherState{}