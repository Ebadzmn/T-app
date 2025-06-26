import 'package:get/get.dart';

enum TaskStatus { pending, complete, inProgress }

class TaskModel {
  int? id;
  String title;
  String description;
  DateTime date;
  Rx<TaskStatus> status;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    TaskStatus status = TaskStatus.pending,
  }) : status = Rx<TaskStatus>(status);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'status': status.value == TaskStatus.complete ? 1 : 0
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
        id: map['id'],
        title: map['title'],
        description: map['description'],
        date: DateTime.parse(map['date']),
        status: map['status'] == 1 ? TaskStatus.complete : TaskStatus.pending);
  }
}
