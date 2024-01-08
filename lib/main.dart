import 'package:flutter/material.dart';

import 'package:whodunit/screens/living_room_home_screen.dart';

void main() {
  runApp(const Whodunit());
}

class Whodunit extends StatelessWidget {
  const Whodunit({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whodunit',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      home: const LivingRoom(title: 'Living Room'),
    );
  }
}
