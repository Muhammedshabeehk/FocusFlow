import 'package:flutter/material.dart';

class NavigationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color iconColor;

  const NavigationTile({
    super.key,
    required this.icon,
    required this.title,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      // decoration: _tileDecoration(),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withOpacity(0.15),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  // BoxDecoration _tileDecoration() {
  //   return BoxDecoration(
  //     color: Theme.of(context).colorScheme.surface,
  //     borderRadius: BorderRadius.circular(12),
  //   );
  // }
}
