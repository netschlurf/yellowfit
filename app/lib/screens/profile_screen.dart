import 'package:flutter/material.dart';

import '../widgets/placeholder_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String title = 'Profil';
  static const IconData icon = Icons.person;

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: title, icon: icon);
  }
}
