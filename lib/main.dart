import 'package:flutter/material.dart';
import 'package:whod_charprofilescreens/screens/living_room_home_screen.dart';
import 'package:whod_charprofilescreens/screens/splash_screen.dart';
import 'package:whod_charprofilescreens/theme.dart'; // Import the splash_screen.dart file
import 'package:whod_charprofilescreens/models/character_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WHODUNIT',
      theme: darkTheme,
      home: LivingRoomHomeScreen(), // Open the SplashScreen first
    );
  }
}
