part of 'todo_bloc.dart';

@immutable 
sealed class TodoEvent {}

final class LoadTodoEvent extends TodoEvent{}

final class CreateTodoEvent extends TodoEvent{
  CreateTodoEvent({required this.todoModel});

  final TodoModel todoModel;
}

final class DeleteTodoEvent extends TodoEvent{
  DeleteTodoEvent({required this.id});

  final int id;
}