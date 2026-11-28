import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import 'package:flutter_hmw5/data/repository/weather_repository.dart';
import 'package:flutter_hmw5/data/models/city_model.dart';

part 'city_event.dart';
part 'city_state.dart';

class CityBloc extends Bloc<CityEvent, CityState> {
  final WeatherRepository _repository = WeatherRepository();

CityBloc(): super(CityInitial()) {
  on<SearchCityEvent>((event, emit) async{
    try{
    emit(LoadingCityState());
    final List<CityModel> cityList = await _repository.searchCity(
      event.name,
      );
    emit(LoadedgCityState(list: cityList));
    }catch (error, stackTrace) {

      print(error);
      print(stackTrace);

      emit(ErrorCityState());
    }

  });
}
}