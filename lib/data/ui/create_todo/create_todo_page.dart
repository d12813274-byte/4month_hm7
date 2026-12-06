import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hmw5/data/models/todo_model.dart';
import 'package:flutter_hmw5/data/ui/todo/bloc/todo_bloc.dart';

class CreateTodoPage extends StatefulWidget {
  const CreateTodoPage({super.key});

  @override
  State<CreateTodoPage> createState() => _CreateTodoPageState();
}

class _CreateTodoPageState extends State<CreateTodoPage> {
  final TodoBloc _todoBloc = TodoBloc();

  final TextEditingController _userId = TextEditingController();
  final TextEditingController _todo = TextEditingController();
  bool isCompleted = false;

  @override
  void dispose() {
    _todoBloc.close();
    _userId.dispose();
    _todo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _todo,
              decoration: InputDecoration(hintText: "Todo"),
            ),
            TextField(
              controller: _userId,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: "userId"),
            ),
            Checkbox(
              value: isCompleted,
              onChanged: (value){
                setState(() {
                  isCompleted = value ?? false;
                });
              },
            ),
            BlocConsumer<TodoBloc, TodoState>(
              bloc: _todoBloc,
              listener: (context, state){
                if(state is SuccessCreatedTodoState){
                  Navigator.pop(context);
                }
                if(state is ErrorTodoState){
                  showOkAlertDialog(
                    context: context,
                    title: "Error",
                    message: "Todo error",
                  );
                }
              },
              builder: (context, state) {
                final bool isLoading = state is LoadingTodoState;
                return TextButton(
                  onPressed: isLoading
                      ? null
                      : (){
                          _todoBloc.add(
                            CreateTodoEvent(
                              todoModel: TodoModel(
                                todo: _todo.text,
                                completed: isCompleted,
                                userId: _userId.text,
                              ),
                            ),
                          );
                        },
                  child: Text(isLoading ? "Loading" : "CREATE"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}