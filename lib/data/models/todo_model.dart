class TodoModel {
  TodoModel({
    this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });
  final int? id;
  final String todo;
  final bool completed;
  final String userId;

  factory TodoModel.fromJson(Map<String, dynamic> json){
    return TodoModel(
      id: json["id"],
      todo: json["todo"], 
      completed: json["completed"], 
      userId: json["userId"].toString(),
      );
  }
  Map<String, dynamic> toJson(){
    return {
      "userId": userId,
      "todo": todo,
      "completed": completed,
    };
  }
}