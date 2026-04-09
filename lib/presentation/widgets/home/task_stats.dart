import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../cubit/task_cubit.dart';
import '../../cubit/task_state.dart';

class TaskStats extends StatelessWidget {
  const TaskStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF0D47A1),
            Color(0xFF1976D2),
            Theme.of(context).colorScheme.surface,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(children: [_buildHeader(), _buildStats()]),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: const BoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hello, GoodDay!",
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
          SizedBox(height: 5),
          Text(
            DateFormat('EEEE, MMMM dd').format(DateTime.now()),
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        if (state is! LoadedTaskState) {
          return const SizedBox();
        }

        final cubit = context.read<TaskCubit>();

        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(blurRadius: 6, offset: Offset(0, 2))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem(title: "${cubit.totalTasks}", subtitle: "Tasks"),
              _statItem(title: "${cubit.todayTasks}", subtitle: "Today"),
              _statItem(
                title: "${cubit.completedTasks}",
                subtitle: "Completed",
              ),
              _statItem(
                title: "${(cubit.completionRate * 100).toStringAsFixed(0)}%",
                subtitle: "Progress",
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _statItem({required String title, required String subtitle}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
