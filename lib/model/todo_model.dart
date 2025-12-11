import 'dart:convert';

class TodoModel {
  final int id;
  final String todo;
  final bool completed;
  final int userId;

  TodoModel({
    required this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) => TodoModel(
        id: json["id"],
        todo: json["todo"],
        completed: json["completed"],
        userId: json["userId"], 
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'todo': todo,
      'completed': completed,
      'userId': userId,
    };
  }

  String toJson() => json.encode(toMap());

  factory TodoModel.fromJsonString(String source) =>
      TodoModel.fromJson(json.decode(source));

  @override
  String toString() =>
      'TodoModel(id: $id, todo: $todo, completed: $completed, userId: $userId)';
}
