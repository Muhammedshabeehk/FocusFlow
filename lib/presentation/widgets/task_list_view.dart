import 'package:flutter/widgets.dart';

import 'home/task_tile.dart';

class TaskListView extends StatelessWidget {
  final List tasks;

  const TaskListView({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(child: Text("No tasks found"));
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (_, index) {
        final task = tasks[index];
        return TaskTile(task: task);
      },
    );
  }
}