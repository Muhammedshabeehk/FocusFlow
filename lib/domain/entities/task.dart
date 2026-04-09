class Task {
  final String id;
  final String title;
  final String description;
  final DateTime? time;
  final String categoryId;
  final bool isCompleted;
  final String priority;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.time,
    required this.categoryId,
    this.isCompleted = false,
    this.priority = 'Low',
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? time,
    String? categoryId,
    bool? isCompleted,
    String? priority,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      time: time ?? this.time,
      categoryId: categoryId ?? this.categoryId,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
    );
  }
}
