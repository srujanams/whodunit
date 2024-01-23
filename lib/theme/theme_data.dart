import 'package:flutter/material.dart';

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  textTheme: const TextTheme(
    displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    //this makes typing text white (I think)
    bodyLarge: TextStyle(fontSize: 18, color: Colors.white70),
  ),
  appBarTheme: const AppBarTheme(
    color: Color(0xff194631),
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
  ),

  colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xff6edca9),
      //seedColor: const Color(0xff163929), //original seed I used
      //this also affects the theme significantly
      brightness: Brightness.dark
  ),
);