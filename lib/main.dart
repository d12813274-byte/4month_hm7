import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';
import 'package:flutter_hmw5/data/ui/city/city_page.dart';

void main() {
 
    Bloc.observer = TalkerBlocObserver();
    runApp(MaterialApp(home: CityPage()));
}