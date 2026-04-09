import 'package:hive/hive.dart';

import '../../domain/entities/task_category.dart';

part 'task_category_model.g.dart';

@HiveType(typeId: 1)
class CategoryModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int iconCodePoint;

  CategoryModel({
    required this.id,
    required this.name,
    required this.iconCodePoint,
  });

  factory CategoryModel.fromEntity(
    TaskCategory category,
  ) {
    return CategoryModel(
      id: category.id,
      name: category.name,
      iconCodePoint:
          category.iconCodePoint,
    );
  }

  TaskCategory toEntity() {
    return TaskCategory(
      id: id,
      name: name,
      iconCodePoint:
          iconCodePoint,
    );
  }
}