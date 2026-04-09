import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_routes.dart';
import '../../cubit/task_cubit.dart';
import '../../cubit/task_state.dart';
import '../../widgets/home/category_item_widgets.dart';
import '../../widgets/home/task_stats.dart';
import '../../widgets/task_list_view.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void openAddTask(BuildContext context) {
    Navigator.pushNamed(
      context,
      AppRoutes.addTask,
      arguments: context.read<TaskCubit>(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      floatingActionButton: FloatingActionButton(
        heroTag: "add_Task",
        onPressed: () => openAddTask(context),
        child: const Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: SafeArea(
        child: Column(
          children: [TaskStats(), _buildTaskList(), CategoryItem()],
        ),
      ),
    );
  }

  Widget _buildTaskList() {
    return Expanded(
      child: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state is LoadedTaskState) {
            return TaskListView(tasks: state.tasks);
          } else if (state is ErrorTaskState) {
            return Center(child: Text(state.message));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
