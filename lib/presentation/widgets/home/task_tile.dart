import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../domain/entities/task.dart';
import '../../cubit/task_cubit.dart';
import '../../pages/manage_task_screen/add_task_screen.dart';

class TaskTile extends StatelessWidget {
  final Task task;

  const TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TaskCubit>();

    return Slidable(
      key: ValueKey(task.id),

      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (_) => _onEdit(context, cubit),
            backgroundColor: Colors.blue,
            // foregroundColor: Colors.white,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            icon: Icons.edit,
            label: 'Edit',
            borderRadius: BorderRadius.circular(12),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Material(
          borderRadius: BorderRadius.circular(14),
          elevation: 2,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => cubit.toggleTaskStatus(task),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  _buildStatusIndicator(),
                  const SizedBox(width: 12),
                  Expanded(child: _buildTitle(context)),
                  const SizedBox(width: 8),
                  _buildPriorityTag(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIndicator() {
    final color = _priorityColor;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: task.isCompleted
          ? Icon(
              Icons.check,
              key: const ValueKey('done'),
              color: color,
              size: 22,
            )
          : Container(
              key: const ValueKey('pending'),
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2),
              ),
            ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      task.title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        decoration: task.isCompleted ? TextDecoration.lineThrough : null,
        color: task.isCompleted
            ? Colors.grey
            : Theme.of(context).textTheme.bodyLarge?.color,
      ),
    );
  }

  Widget _buildPriorityTag() {
    final color = _priorityColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        task.priority,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Future<void> _onEdit(BuildContext context, TaskCubit cubit) async {
    await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: TaskFormPage(initialTask: task),
        ),
      ),
    );
  }

  Color get _priorityColor {
    switch (task.priority.toUpperCase()) {
      case "HIGH": // High
        return Colors.red;
      case "MEDIUM": // Medium
        return Colors.orange;
      case "LOW": // Low
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
