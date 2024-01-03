import 'package:flutter/material.dart';

class WhodunitHome extends StatelessWidget {
  const WhodunitHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Living Room',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const LivingRoom(title: 'Living Room'),
    );
  }
}

class LivingRoom extends StatefulWidget {
  const LivingRoom({super.key, required this.title});

  final String title;

  @override
  State<LivingRoom> createState() => _LivingRoomState();
}

class _LivingRoomState extends State<LivingRoom> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),*/
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/backgrounds/LivingRoom_V2.png"),
            fit: BoxFit.cover,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
        backgroundColor: Colors.transparent,
      ),
    );
  }
}