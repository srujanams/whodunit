import 'package:flutter/material.dart';

import 'package:whodunit/screens/living_room__home.dart';
import 'package:whodunit/theme/theme_data.dart';

void main() {
  runApp(const Whodunit());
}

class Whodunit extends StatelessWidget {
  const Whodunit({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whodunit',
      //here you can comment out the darkTheme to see how it looks without it
      theme: darkTheme,
      home: const LivingRoom(title: 'Living Room'),
    );
  }
}
