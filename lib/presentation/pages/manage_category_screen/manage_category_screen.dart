import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/task_category.dart';
import '../../cubit/category_cubit.dart';
import '../../widgets/category/category_icon_picker.dart';
import '../../widgets/category/category_name_field.dart';
import '../../widgets/category/category_save_button.dart';
import '../../widgets/reusable_show_dialog.dart';

class CategoryFormPage extends StatefulWidget {
  final TaskCategory? category;

  const CategoryFormPage({super.key, this.category});

  bool get isEditMode => category != null;

  @override
  State<CategoryFormPage> createState() => _CategoryFormPageState();
}

class _CategoryFormPageState extends State<CategoryFormPage> {
  late final TextEditingController _nameController;

  late IconData _selectedIcon;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.category?.name ?? '');

    _selectedIcon = widget.category != null
        ? IconData(widget.category!.iconCodePoint, fontFamily: 'MaterialIcons')
        : Icons.work;
  }

  Future<void> _saveCategory() async {
    final cubit = context.read<CategoryCubit>();

    final category = TaskCategory(
      id:
          widget.category?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      iconCodePoint: _selectedIcon.codePoint,
    );

    if (widget.isEditMode) {
      await cubit.editCategory(category);
    } else {
      await cubit.addCategory(category);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.isEditMode;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Category' : 'Add Category'),
        actions: [
          if (isEdit)
            IconButton(
              onPressed: () {
                showCategoryDeleteDialog(context, widget.category!);
              },
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CategoryNameField(controller: _nameController),

            const SizedBox(height: 24),

            CategoryIconPicker(
              selectedIcon: _selectedIcon,
              onIconSelected: (icon) {
                setState(() {
                  _selectedIcon = icon;
                });
              },
            ),

            const Spacer(),

            CategorySaveButton(isEdit: isEdit, onPressed: _saveCategory),
          ],
        ),
      ),
    );
  }
}
