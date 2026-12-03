import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';
import 'package:flutter_hmw5/data/ui/todo/bloc/todo_page.dart';

void main() {
 
    Bloc.observer = TalkerBlocObserver();
    runApp(MaterialApp(home: TodoPage()));
    }