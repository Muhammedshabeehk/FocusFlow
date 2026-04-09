import 'package:flutter/material.dart';

class AiAssistantScreen extends StatelessWidget {
  const AiAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text("AI Assistant")),
      body: Center(
        child: Text(
          "AI Assistant coming soon!",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
