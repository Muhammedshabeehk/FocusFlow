
import '../../domain/entities/task_category.dart';

abstract class CategoryState {
  const CategoryState();
}

class CategoryInitialState extends CategoryState {
  const CategoryInitialState();
}

class CategoryLoadingState extends CategoryState {
  const CategoryLoadingState();
}

class CategoryLoadedState extends CategoryState {
  final List<TaskCategory> categories;
  final String? selectedCategoryId;

  const CategoryLoadedState({
    required this.categories,
    this.selectedCategoryId,
  });

  CategoryLoadedState copyWith({
    List<TaskCategory>? categories,
    String? selectedCategoryId,
  }) {
    return CategoryLoadedState(
      categories:
          categories ?? this.categories,
      selectedCategoryId:
          selectedCategoryId ??
              this.selectedCategoryId,
    );
  }
}

class CategoryErrorState extends CategoryState {
  final String message;

  const CategoryErrorState(this.message);
}