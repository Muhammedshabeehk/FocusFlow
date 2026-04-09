import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focusflow/core/constants/constants.dart';

import '../../../core/constants/defult_categories.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_category.dart';
import '../../cubit/category_cubit.dart';
import '../../cubit/category_state.dart';
import '../../cubit/task_cubit.dart';
import '../../widgets/app_text_feild.dart';
import '../../widgets/manage_task/app_dropdown.dart' show AppDropdown;
import '../../widgets/manage_task/date_picker_field.dart';
import '../../widgets/manage_task/priority_widget.dart';

class TaskFormPage extends StatefulWidget {
  final Task? initialTask;

  const TaskFormPage({super.key, this.initialTask});

  bool get isEditMode => initialTask != null;

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  late String _selectedCategory;
  late String _selectedPriority;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();

    final task = widget.initialTask;

    _titleController = TextEditingController(text: task?.title ?? '');

    _descriptionController = TextEditingController(
      text: task?.description ?? '',
    );

    _selectedCategory = task?.categoryId ?? DefaultCategories.otherId;

    _selectedPriority = _capitalizePriority(task?.priority ?? 'medium');

    _selectedDate = task?.time ?? DateTime.now();
  }

  static String _capitalizePriority(String value) {
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final task = Task(
      id:
          widget.initialTask?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      categoryId: _selectedCategory,
      priority: _selectedPriority.toLowerCase(),
      time: _selectedDate,
      isCompleted: widget.initialTask?.isCompleted ?? false,
    );

    final cubit = context.read<TaskCubit>();

    widget.isEditMode ? cubit.editExistingTask(task) : cubit.addNewTask(task);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.isEditMode;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Task' : 'Add Task')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 16,
              children: [
                AppTextField(
                  controller: _titleController,
                  label: 'Task Title',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Task title is required';
                    }
                    return null;
                  },
                ),

                AppTextField(
                  controller: _descriptionController,
                  label: 'Description',
                  maxLines: 3,
                ),

                _categoryDropdown(),

                PrioritySelector(
                  priorities: AppConstants.priorities,
                  selected: _selectedPriority,
                  onChanged: (value) {
                    setState(() => _selectedPriority = value);
                  },
                ),

                DatePickerField(
                  selectedDate: _selectedDate,
                  onDateSelected: (date) {
                    setState(() => _selectedDate = date);
                  },
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: Text(isEdit ? 'Update Task' : 'Add Task'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoryDropdown() {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        if (state is! CategoryLoadedState) {
          return const SizedBox();
        }

        final categories = state.categories;

        if (categories.isEmpty) {
          return const SizedBox();
        }

        final currentCategory = categories.firstWhere(
          (c) => c.id == _selectedCategory,
          orElse: () => categories.firstWhere(
            (c) => c.id == DefaultCategories.otherId,
            orElse: () => categories.first,
          ),
        );

        return AppDropdown<TaskCategory>(
          value: currentCategory,
          label: 'Category',
          items: categories,
          itemLabelBuilder: (category) => category.name,
          onChanged: (value) {
            if (value == null) return;

            setState(() {
              _selectedCategory = value.id;
            });
          },
        );
      },
    );
  }
}
