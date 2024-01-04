import 'package:flutter/material.dart';

class CharacterChat extends StatefulWidget {
  const CharacterChat({super.key});

  @override
  State<CharacterChat> createState() => _CharacterChatState();
}

class _CharacterChatState extends State<CharacterChat> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Character Chat"),
      ),
      body: Container(

      ),
    );
  }
}