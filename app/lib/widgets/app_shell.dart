import 'package:flutter/material.dart';

import '../screens/profile_screen.dart';
import '../screens/stats_screen.dart';
import '../screens/training_screen.dart';

/// App-Gerüst mit AppBar und Bottom-Navigation zwischen den drei Tabs.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.title});

  final String title;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    TrainingScreen(),
    StatsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(TrainingScreen.icon),
            label: TrainingScreen.title,
          ),
          NavigationDestination(
            icon: Icon(StatsScreen.icon),
            label: StatsScreen.title,
          ),
          NavigationDestination(
            icon: Icon(ProfileScreen.icon),
            label: ProfileScreen.title,
          ),
        ],
      ),
    );
  }
}
