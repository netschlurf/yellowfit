import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';

void main() {
  runApp(const PamukFitnessApp());
}

class PamukFitnessApp extends StatelessWidget {
  const PamukFitnessApp({super.key});

  static const String title = 'Pamuk Fitness';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const AppShell(title: title),
    );
  }
}
