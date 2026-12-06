part of 'todo_bloc.dart';

@immutable 
sealed class TodoState {}

final class TodoInitial extends TodoState {}

final class ErrorTodoState extends TodoState{}

final class LoadingTodoState extends TodoState{}

final class LoadedTodoState extends TodoState{
  LoadedTodoState({required this.list});
  final List<TodoModel> list;
}

final class SuccessCreatedTodoState extends TodoState {
  SuccessCreatedTodoState({required this.todoModel});

  final TodoModel todoModel;
}