import '../../domain/entities/task.dart';

abstract class TaskState {}

class InitialTaskState extends TaskState {}

class LoadedTaskState extends TaskState {
  final List<Task> tasks;
  LoadedTaskState(this.tasks);
}

class ErrorTaskState extends TaskState {
  final String message;
  ErrorTaskState(this.message);
}

class LoadingTaskState extends TaskState {}
