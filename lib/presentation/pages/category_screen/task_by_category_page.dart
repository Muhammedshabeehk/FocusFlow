import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/task_category.dart';
import '../../cubit/task_cubit.dart';
import '../../cubit/task_state.dart';
import '../../widgets/task_list_view.dart';

class TasksByCategoryPage extends StatelessWidget {
  final TaskCategory category;

  const TasksByCategoryPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state is LoadedTaskState) {
            final filteredTasks = state.tasks
                .where((t) => t.categoryId == category.id)
                .toList();

            if (filteredTasks.isEmpty) {
              return const Center(child: Text("No tasks in this category"));
            }

            return TaskListView(tasks: filteredTasks);
          } else if (state is ErrorTaskState) {
            return Center(child: Text(state.message));
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
