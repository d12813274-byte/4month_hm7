import 'package:bloc/bloc.dart';

import 'package:meta/meta.dart';

import 'package:flutter_hmw5/data/models/weather_model.dart';
import 'package:flutter_hmw5/data/repository/weather_repository.dart';

part 'weather_event.dart';
part 'weaher_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
final WeatherRepository repository = WeatherRepository();

WeatherBloc(): super (WeatherInitial()) {

on<TemperatureCityEvent>((event, emit) async{
try{
  emit(LoadingWeatherState());
  final WeatherModel weather = await repository.getTemperature(
  event.lat, 
  event.lon
  );
  emit(LoadedWeatherState(weatherModel: weather));
} catch (error, stackTrace) {
print(error);
print(stackTrace);
emit(ErrorWeatherState());
}

   });
 }
}