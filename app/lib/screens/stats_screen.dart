import 'package:flutter/material.dart';

import '../widgets/placeholder_screen.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  static const String title = 'Statistik';
  static const IconData icon = Icons.bar_chart;

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: title, icon: icon);
  }
}
