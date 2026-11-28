class WeatherModel {

final double latitude;
final double longitude;
final String temperatureUnit;
final CurrentWeather currentWeather;

WeatherModel({

required this.latitude,
required this.longitude,
required this.temperatureUnit,
required this.currentWeather,
});

factory WeatherModel.fromJson(Map<String, dynamic>json){

return WeatherModel(latitude: (json["latitude"] as num).toDouble(),
longitude: (json["longitude"] as num).toDouble(),
temperatureUnit: json["current_weather_units"]["temperature"],
currentWeather:  CurrentWeather.fromJson(json["current_weather"]),


);
  }
}

class CurrentWeather {
  CurrentWeather({required this.temperature});

  final double temperature;

  factory CurrentWeather.fromJson(Map<String, dynamic>json){
    return CurrentWeather(temperature: (json["temperature"] as num).toDouble());
  }
}