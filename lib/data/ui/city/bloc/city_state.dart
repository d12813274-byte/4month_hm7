part of 'city_bloc.dart';

@immutable 
sealed class CityState {}

final class CityInitial extends CityState{}

final class LoadingCityState extends CityState{}
final class LoadedgCityState extends CityState{
  LoadedgCityState({required this.list});
  final List<CityModel> list;
}
final class ErrorCityState extends CityState{}