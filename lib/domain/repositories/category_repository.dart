import '../entities/task_category.dart';

abstract class CategoryRepository {
  Future<List<TaskCategory>> getCategories();

  Future<void> addCategory(
    TaskCategory category,
  );

  Future<void> editCategory(
    TaskCategory category,
  );

  Future<void> deleteCategory(
    String categoryId,
  );
}