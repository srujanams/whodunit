import 'package:flutter/material.dart';
import 'package:whodunit/application_layer/screens/story_introduction_screen.dart';
import 'package:whodunit/theme/theme_data.dart';

Future<void> main() async {

  runApp(
    MaterialApp(
      title: 'whodunit',
      theme: darkTheme,
      home: const StoryIntroduction(),
    ),
  );
}
