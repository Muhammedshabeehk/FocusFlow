import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/defult_categories.dart';
import '../../domain/entities/task_category.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/usecases/categorytask_servies.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepository repository;
  final CategoryTaskService categoryTaskService;

  CategoryCubit(this.repository, this.categoryTaskService)
    : super(const CategoryInitialState());

  List<TaskCategory> _allCategories = [];

  Future<void> loadCategories() async {
    try {
      emit(const CategoryLoadingState());

      _allCategories = await repository.getCategories();

      final hasOther = _allCategories.any(
        (category) => category.id == DefaultCategories.otherId,
      );

      if (!hasOther) {
        final otherCategory = TaskCategory(
          id: DefaultCategories.otherId,
          name: DefaultCategories.otherName,
          iconCodePoint: DefaultCategories.otherIconCodePoint,
        );

        await repository.addCategory(otherCategory);

        _allCategories = await repository.getCategories();
      }

      emit(CategoryLoadedState(categories: _allCategories));
    } catch (e) {
      emit(const CategoryErrorState('Failed to load categories'));
    }
  }

  Future<void> addCategory(TaskCategory category) async {
    try {
      await repository.addCategory(category);

      await loadCategories();
    } catch (e) {
      emit(const CategoryErrorState('Failed to add category'));
    }
  }

  Future<void> editCategory(TaskCategory category) async {
    try {
      if (category.id == DefaultCategories.otherId) {
        return;
      }
      await repository.editCategory(category);

      await loadCategories();
    } catch (e) {
      emit(const CategoryErrorState('Failed to edit category'));
    }
  }

  Future<void> deleteCategory(String categoryId) async {
    try {
      if (categoryId == DefaultCategories.otherId) return;

      await repository.deleteCategory(categoryId);

      await categoryTaskService.reassignTasksToOther(categoryId);

      await loadCategories();
    } catch (e) {
      emit(const CategoryErrorState('Failed to delete category'));
    }
  }

  void selectCategory(String? categoryId) {
    if (state is! CategoryLoadedState) {
      return;
    }

    emit(
      (state as CategoryLoadedState).copyWith(selectedCategoryId: categoryId),
    );
  }

  void searchCategory(String query) {
    final filtered = _allCategories
        .where(
          (category) =>
              category.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    emit(CategoryLoadedState(categories: filtered));
  }
}
