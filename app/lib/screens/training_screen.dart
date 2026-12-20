import 'package:flutter/material.dart';

import '../widgets/placeholder_screen.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  static const String title = 'Training';
  static const IconData icon = Icons.fitness_center;

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: title, icon: icon);
  }
}
