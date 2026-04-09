import 'package:hive/hive.dart';
import '../../domain/entities/task.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends Task {
  @HiveField(0)
  @override
  final String id;

  @HiveField(1)
  @override
  final String title;

  @HiveField(2)
  @override
  final String description;

  @HiveField(3)
  @override
  final DateTime? time;

  @HiveField(4)
  @override
  final String categoryId;

  @HiveField(5)
  @override
  final bool isCompleted;

  @HiveField(6)
  @override
  final String priority;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    this.time,
    required this.categoryId,
    this.isCompleted = false,
    this.priority = 'normal',
  }) : super(
          id: id,
          title: title,
          description: description,
          time: time,
          categoryId: categoryId,
          isCompleted: isCompleted,
          priority: priority,
        );

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      time: task.time,
      categoryId: task.categoryId,
      isCompleted: task.isCompleted,
      priority: task.priority,
    );
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      categoryId: json['categoryId'],
      priority: json['priority'] ?? 'normal',
      isCompleted: json['isCompleted'] ?? false,
      time: json['time'] != null
          ? DateTime.parse(json['time'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'categoryId': categoryId,
      'priority': priority,
      'isCompleted': isCompleted,
      'time': time?.toIso8601String(),
    };
  }

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      time: time,
      categoryId: categoryId,
      isCompleted: isCompleted,
      priority: priority,
    );
  }
}