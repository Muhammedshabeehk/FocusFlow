import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/theme_cubit.dart';
import '../../widgets/settings_page/navigation_tile.dart';
import '../../widgets/settings_page/profile_card.dart';
import '../../widgets/settings_page/switch_tile.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(elevation: 0, title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ProfileCard(),

          const SizedBox(height: 16),

          // Settings Items
          SwitchTile(
            icon: Icons.notifications,
            title: "Notifications",
            value: notifications,
            onChanged: (val) {
              setState(() => notifications = val);
            },
            iconColor: Colors.orange,
          ),

          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              final isDark = themeMode == ThemeMode.dark;

              return SwitchTile(
                icon: Icons.dark_mode,
                title: "Dark Mode",
                value: isDark,
                onChanged: (val) {
                  context.read<ThemeCubit>().toggleTheme(val);
                },
                iconColor: Colors.indigo,
              );
            },
          ),

          NavigationTile(
            icon: Icons.sync,
            title: "Data Backup & Sync",
            iconColor: Colors.teal,
          ),

          NavigationTile(
            icon: Icons.palette,
            title: "App Theme",
            iconColor: Colors.blue,
          ),

          NavigationTile(
            icon: Icons.info,
            title: "About",
            iconColor: Colors.cyan,
          ),

          NavigationTile(
            icon: Icons.logout,
            title: "Logout",
            iconColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
