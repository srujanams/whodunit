import 'package:flutter/material.dart';

class CharacterProfile extends StatefulWidget {
  const CharacterProfile({super.key});

  @override
  State<CharacterProfile> createState() => _CharacterProfileState();
}

class _CharacterProfileState extends State<CharacterProfile> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Character Profile"),
      ),
      body: Container(

      ),
    );
  }
}