import 'package:flutter/material.dart';

class CategorySaveButton
    extends StatelessWidget {
  final bool isEdit;
  final VoidCallback onPressed;

  const CategorySaveButton({
    super.key,
    required this.isEdit,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(
          isEdit
              ? 'Update Category'
              : 'Create Category',
        ),
      ),
    );
  }
}