import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/defult_categories.dart';
import '../../domain/entities/task_category.dart';
import '../cubit/category_cubit.dart';
import '../cubit/task_cubit.dart';

Future<void> showAppDialog({
  required BuildContext context,
  required String title,
  required String content,
  required String confirmText,
  String cancelText = 'Cancel',
  required Future<void> Function() onConfirm,
}) {
  return showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () async {
              await onConfirm();

              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
}

void showCategoryDeleteDialog(BuildContext context, TaskCategory category) {
   if (category.id == DefaultCategories.otherId) {
    // Optional: show info toast/snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cannot delete system category "Other"')),
    );
    return;
  }
  
  showAppDialog(
    context: context,
    title: 'Delete',
    content: 'Delete this category?',
    confirmText: 'Delete',
    onConfirm: () async {
      await context.read<CategoryCubit>().deleteCategory(category.id);

      if (context.mounted) {
        Navigator.pop(context); // optional second pop if needed
      }
    },
  );
}

void showTaskDeleteDialog(BuildContext context, String taskId) {
  showAppDialog(
    context: context,
    title: 'Delete Task',
    content: 'Are you sure you want to delete this task?',
    confirmText: 'Delete',
    onConfirm: () async {
      await context.read<TaskCubit>().deleteTask(taskId);
    },
  );
}

void showEditConfirmDialog(BuildContext context) {
  showAppDialog(
    context: context,
    title: 'Save Changes',
    content: 'Do you want to save changes?',
    confirmText: 'Save',
    onConfirm: () async {
      // call update logic
    },
  );
}
