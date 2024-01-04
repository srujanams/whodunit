import 'package:flutter/material.dart';

class StoryIntro extends StatefulWidget {
  const StoryIntro({super.key});

  @override
  State<StoryIntro> createState() => _StoryIntroState();
}

class _StoryIntroState extends State<StoryIntro> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Story Intro"),
      ),
      body: Container(

      ),
    );
  }
}