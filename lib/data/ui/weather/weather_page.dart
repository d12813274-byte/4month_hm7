import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hmw5/data/ui/weather/bloc/weather_bloc.dart';

class WeatherPage extends StatefulWidget {

const WeatherPage({super.key, required this.lat, required this.lon});

final String lat;
final String lon;

@override

State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final WeatherBloc _weatherBloc = WeatherBloc();

@override
void initState() {
  super.initState();
  _weatherBloc.add(TemperatureCityEvent(
    lat: widget.lat,
    lon: widget.lon,
  ));
}

@override
void dispose() {
  _weatherBloc.close();
  super.dispose();
}

@override

Widget build(BuildContext context) {

return Scaffold(

appBar: AppBar(title: const Text("Погода")),

body: Center(

child: BlocBuilder<WeatherBloc, WeatherState>(
  bloc: _weatherBloc,

builder: (context, state) {

if (state is LoadingWeatherState) {
  return CircularProgressIndicator.adaptive();
}
else if (state is LoadedWeatherState) {
  return Text(
    "${state.weatherModel.currentWeather.temperature} ${state.weatherModel.temperatureUnit}",
    style: TextStyle(fontSize: 60),
  );
}
else if (state is ErrorWeatherState) {
  return Text(
    "Ошибка",
    style: TextStyle(fontSize: 100, color: Colors.red),
  );
}
else {
  return SizedBox();
}

                 },
            ),
        ),
    );
  } 
}