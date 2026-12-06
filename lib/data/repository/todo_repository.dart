import 'package:dio/dio.dart';
import 'package:flutter_hmw5/data/models/todo_model.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class TodoRepository {
  TodoRepository(){
    _dio.interceptors.add(TalkerDioLogger());
  }
  final Dio _dio = Dio();

  Future<List<TodoModel>> getTodos() async {
    final Response response = await _dio.get("https://dummyjson.com/todos");
    List<TodoModel> list = [];
    List<dynamic> listResponse = response.data["todos"];
    listResponse.forEach((json){
      list.add(TodoModel.fromJson(json));
    });
    return list;
  }

  Future<TodoModel> createTodo(
    TodoModel todoModel
    )async{
    final Response response = await _dio.post("https://dummyjson.com/todos/add",
    data: todoModel.toJson(),
    );

    return TodoModel.fromJson(response.data);
    
  }

  Future<void> deleteTodo(int id) async {
    await _dio.delete("https://dummyjson.com/todos/$id");
  }
}