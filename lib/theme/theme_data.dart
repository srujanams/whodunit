import 'package:flutter/material.dart';

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  textTheme: const TextTheme(
    displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(fontSize: 18, color: Colors.white70),
  ),
  appBarTheme: const AppBarTheme(
    color: Color(0xFF1f3c4a),
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(fontSize: 18 , fontWeight: FontWeight.bold, color: Colors.white),
  ),

  colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1f3c4a),
      brightness: Brightness.dark
  ),
);