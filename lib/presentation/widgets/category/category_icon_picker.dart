import 'package:flutter/material.dart';
import 'package:focusflow/core/constants/constants.dart';

class CategoryIconPicker extends StatelessWidget {
  final IconData selectedIcon;
  final ValueChanged<IconData> onIconSelected;

  const CategoryIconPicker({
    super.key,
    required this.selectedIcon,
    required this.onIconSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: AppConstants.icons.map((icon) {
        final isSelected = selectedIcon.codePoint == icon.codePoint;

        return GestureDetector(
          onTap: () => onIconSelected(icon),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(width: isSelected ? 2 : 1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon),
          ),
        );
      }).toList(),
    );
  }
}
