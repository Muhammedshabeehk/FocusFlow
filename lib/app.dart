import 'package:flutter/material.dart';
import 'presentation/pages/ai_assistant_screen/ai_assistant_screen.dart';
import 'presentation/pages/category_screen/category_screen.dart';
import 'presentation/pages/home/home_screen.dart';
import 'presentation/pages/settings_screen/settings_screen.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int currentIndex = 0;

  final pages = [
    HomePage(),
    const CategoriesPage(),
    const AiAssistantScreen(),
    const SettingsPage(),
  ];

  void onTabTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTabTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.pause), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
