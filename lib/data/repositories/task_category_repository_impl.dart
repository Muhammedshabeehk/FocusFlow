import 'package:hive/hive.dart';

import '../../domain/entities/task_category.dart';
import '../../domain/repositories/category_repository.dart';
import '../models/task_category_model.dart';

class CategoryRepositoryImpl
    implements CategoryRepository {
  final Box<CategoryModel> categoryBox;

  CategoryRepositoryImpl(this.categoryBox);

  @override
  Future<List<TaskCategory>>
      getCategories() async {
    return categoryBox.values
        .map((e) => e.toEntity())
        .toList();
  }

  @override
  Future<void> addCategory(
    TaskCategory category,
  ) async {
    await categoryBox.put(
      category.id,
      CategoryModel.fromEntity(category),
    );
  }

  @override
  Future<void> editCategory(
    TaskCategory category,
  ) async {
    await categoryBox.put(
      category.id,
      CategoryModel.fromEntity(category),
    );
  }

  @override
  Future<void> deleteCategory(
    String categoryId,
  ) async {
    await categoryBox.delete(categoryId);
  }
}