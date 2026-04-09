import 'package:hive/hive.dart';

import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final Box<TaskModel> taskBox;

  TaskRepositoryImpl(this.taskBox);

  @override
  Future<List<Task>> getTasks() async {
    return taskBox.values
        .map((task) => task.toEntity())
        .toList();
  }

  @override
  Future<void> addTask(Task task) async {
    final taskModel = TaskModel.fromEntity(task);

    await taskBox.put(task.id, taskModel);
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await taskBox.delete(taskId);
  }

  @override
  Future<void> updateTask(Task task) async {
    final taskModel = TaskModel.fromEntity(task);

    await taskBox.put(task.id, taskModel);
  }
}