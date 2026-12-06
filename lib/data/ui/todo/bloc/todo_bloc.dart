import 'package:bloc/bloc.dart';
import 'package:flutter_hmw5/data/models/todo_model.dart';
import 'package:flutter_hmw5/data/repository/todo_repository.dart';
import 'package:meta/meta.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState>{
  final TodoRepository repository = TodoRepository();

  TodoBloc() : super(TodoInitial()) {
    on<LoadTodoEvent>((event, emit) async{
      try{
        emit(LoadingTodoState());
        final List<TodoModel> list = await repository.getTodos();
        emit(LoadedTodoState(list: list)); 
      }catch(e,s){
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });

    on<CreateTodoEvent>((event, emit) async {
      try{
        emit(LoadingTodoState());
        final TodoModel todoModel = await repository.createTodo(
          event.todoModel,
        );
        emit(SuccessCreatedTodoState(todoModel: todoModel));
      }catch(e,s){
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });

    on<DeleteTodoEvent>((event, emit) async {
      final currentState = state;
      if (currentState is! LoadedTodoState) return;
      try{
        await repository.deleteTodo(event.id);
        final List<TodoModel> newList = currentState.list
            .where((todo) => todo.id != event.id)
            .toList();
        emit(LoadedTodoState(list: newList));
      }catch(e,s){
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });
  }
}