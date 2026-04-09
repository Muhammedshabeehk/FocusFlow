import 'package:flutter/material.dart';

class PrioritySelector extends StatelessWidget {
  final List<String> priorities;
  final String selected;
  final ValueChanged<String> onChanged;

  const PrioritySelector({
    super.key,
    required this.priorities,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: priorities.map((priority) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: Text(priority),
            selected: selected == priority,
            onSelected: (_) => onChanged(priority),
          ),
        );
      }).toList(),
    );
  }
}