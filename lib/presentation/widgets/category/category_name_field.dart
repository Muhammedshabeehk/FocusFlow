import 'package:flutter/material.dart';

class CategoryNameField
    extends StatelessWidget {
  final TextEditingController
      controller;

  const CategoryNameField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration:
          const InputDecoration(
        labelText: 'Category Name',
        border:
            OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null ||
            value.trim().isEmpty) {
          return 'Required';
        }
        return null;
      },
    );
  }
}