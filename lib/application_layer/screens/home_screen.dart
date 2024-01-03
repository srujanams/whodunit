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
    /*GestureDetector(
      child: Container(
        width: 120,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.black,
          image: DecorationImage(
            image: AssetImage("images/character_portraits/JudgeJusticeWargrave.png"),
            fit: BoxFit.cover,
          ),
        ),
      ), onTap: () {
        print("you clicked me");
    },
    );*/

    return Scaffold(
      /*appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),*/
      body: Container(
        child: Center(
          child: Material(
            color: Colors.blue,
            elevation: 8,
            shape: CircleBorder(),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: InkWell(
              splashColor: Colors.black26,
              onTap: () {},
              child: Ink.image(
                image: AssetImage("images/character_portraits/JudgeJusticeWargrave.png"),
                height: 100,
                width: 100,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/backgrounds/LivingRoom_V2.png"),
            fit: BoxFit.cover,
          ),
        ),
      ),
      /*floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
        backgroundColor: Colors.transparent,
      ),*/
    );
  }
}