import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whod_charprofilescreens/screens/living_room_home_screen.dart';
import 'package:whod_charprofilescreens/models/character_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Set the status bar color to transparent
    ));
    return MaterialApp(
      title: 'WHODUNIT',
      home: LivingRoomHomeScreen(),
    );
  }
}
