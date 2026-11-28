import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hmw5/data/ui/city/bloc/city_bloc.dart';
import 'package:flutter_hmw5/data/ui/weather/weather_page.dart';

class CityPage extends StatefulWidget {

const CityPage({super.key});

@override

State<CityPage> createState() => _CityPageState();
}

class _CityPageState extends State<CityPage> {
  final CityBloc _cityBloc = CityBloc();

@override
void dispose() {
  _cityBloc.close();
  super.dispose();
}

@override

Widget build(BuildContext context) {

return Scaffold(

body: Column(
  children: [
    const SizedBox(height: 100),

    TextField(
      decoration: const InputDecoration(hintText: "Введите город и нажмите Enter"),
      onSubmitted: (value) {
        _cityBloc.add(SearchCityEvent(
          name: value
        ));
      },
    ),
    Expanded(
      child: BlocBuilder<CityBloc, CityState>(
        bloc: _cityBloc,


builder: (context, state) {


if(state is ErrorCityState) {
  return Center(
    child: Text(
      "Ошибка",
       style:  TextStyle(fontSize: 100, color: Colors.red),
    ),
  );
}
else if (state is LoadingCityState) {
  return Center(child: CircularProgressIndicator.adaptive());
}

else if(state is LoadedgCityState) {
  return ListView.separated(
    itemCount: state.list.length,
    separatorBuilder: (context, index) => Divider(),
    itemBuilder: (context, index) {

      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WeatherPage(
                lat: state.list[index].lat,
                lon: state.list[index].lon,
              ),
            ),
          );
        },
        child: Text("${state.list[index].displayName}",
        style: TextStyle(fontSize: 20),),
      );
    }
    );
}
else{
  return Center(
    child: TextButton(
      onPressed: () {
        _cityBloc.add(SearchCityEvent(
          name: "Almaty",
        ));
      },
      child: Text("load")),
  );
}


},
      ),
    ),
  ],
),
            );
           }
   }