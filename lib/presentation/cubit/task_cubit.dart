import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/task.dart';
import '../../domain/entities/task_category.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/edit_task.dart';
import '../../domain/usecases/get_task.dart';
import 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final EditTask editTask;
  final DeleteTask deleteTask;

  List<Task> _allTasks = [];

  TaskCubit({
    required this.getTasks,
    required this.addTask,
    required this.editTask,
    required this.deleteTask,
  }) : super(InitialTaskState());

  int get totalTasks => _allTasks.length;

  int get completedTasks => _allTasks.where((task) => task.isCompleted).length;

  int get todayTasks => _allTasks.where((task) {
    if (task.time == null) return false;

    final now = DateTime.now();
    final taskDate = task.time!;

    return taskDate.year == now.year &&
        taskDate.month == now.month &&
        taskDate.day == now.day;
  }).length;

  double get completionRate {
    if (_allTasks.isEmpty) return 0;

    return completedTasks / _allTasks.length;
  }

  Future<void> loadTasks() async {
    try {
      emit(LoadingTaskState());

      _allTasks = await getTasks();

      emit(LoadedTaskState(_allTasks));
    } catch (e) {
      emit(ErrorTaskState('Failed to load tasks'));
    }
  }

  Future<void> addNewTask(Task task) async {
    try {
      await addTask(task);
      await loadTasks();
    } catch (e) {
      emit(ErrorTaskState('Failed to add task'));
    }
  }

  Future<void> editExistingTask(Task task) async {
    try {
      await editTask(task);
      await loadTasks();
    } catch (e) {
      emit(ErrorTaskState('Failed to edit task'));
    }
  }

  Future<void> deleteExistingTask(String taskId) async {
    try {
      await deleteTask(taskId);
      await loadTasks();
    } catch (e) {
      emit(ErrorTaskState('Failed to delete task'));
    }
  }

  Future<void> toggleTaskStatus(Task task) async {
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);

    await editExistingTask(updatedTask);
  }

  void filterByCategoryId(String categoryId) {
    final filtered = _allTasks
        .where((task) => task.categoryId == categoryId)
        .toList();

    emit(LoadedTaskState(filtered));
  }

  void showAllTasks() {
    emit(LoadedTaskState(_allTasks));
  }

  List<TaskCategory> getHomeCategories(List<TaskCategory> allCategories) {
    if (allCategories.isEmpty) {
      return [];
    }

    final sorted = List<TaskCategory>.from(allCategories);

    sorted.sort((a, b) {
      final countA = _allTasks.where((task) => task.categoryId == a.id).length;

      final countB = _allTasks.where((task) => task.categoryId == b.id).length;

      return countB.compareTo(countA);
    });

    final topWithTasks = sorted
        .where(
          (category) => _allTasks.any((task) => task.categoryId == category.id),
        )
        .take(4)
        .toList();

    if (topWithTasks.isNotEmpty) {
      return topWithTasks;
    }

    return sorted.take(4).toList();
  }
}
