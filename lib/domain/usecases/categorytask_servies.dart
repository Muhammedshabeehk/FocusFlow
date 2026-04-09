import '../../core/constants/defult_categories.dart';
import '../repositories/task_repository.dart';

class CategoryTaskService {
  final TaskRepository taskRepository;

  CategoryTaskService(this.taskRepository);

  Future<void> reassignTasksToOther(String deletedCategoryId) async {
    final tasks = await taskRepository.getTasks();

    final updates = tasks
        .where((task) => task.categoryId == deletedCategoryId)
        .map(
          (task) => taskRepository.updateTask(
            task.copyWith(categoryId: DefaultCategories.otherId),
          ),
        );

    await Future.wait(updates);
  }
}