class TaskCategory {
  final String id;
  final String name;
  final int iconCodePoint;

  const TaskCategory({
    required this.id,
    required this.name,
    required this.iconCodePoint,
  });

  TaskCategory copyWith({
    String? id,
    String? name,
    int? iconCodePoint,
  }) {
    return TaskCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      iconCodePoint:
          iconCodePoint ?? this.iconCodePoint,
    );
  }
}