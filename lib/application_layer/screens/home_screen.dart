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
        //chat list circle
        child: Center(
          child: Column(
            children: [
              //1st row
              Row(
                children: [
                  Center(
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
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              //2nd row
              Row(
                children: [
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/EthelRogers.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/VeraClaythorne.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              //3rd row
              Row(
                children: [
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/ThomasRogers.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/PhilipLombard.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              //4th row
              Row(
                children: [
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/WilliamHenryBlore.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/EmilyBrent.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              //5th row
              Row(
                children: [
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/AnthonyMarston.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Center(
                        child: Material(
                          color: Colors.blue,
                          elevation: 8,
                          shape: CircleBorder(),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: InkWell(
                            splashColor: Colors.black26,
                            onTap: () {},
                            child: Ink.image(
                              image: AssetImage("images/character_portraits/GeneralJohnGordonMacarthur.png"),
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              //5th row
              Row(
                children: [
                  Center(
                    child: Material(
                      color: Colors.blue,
                      elevation: 8,
                      shape: CircleBorder(),
                      clipBehavior: Clip.antiAliasWithSaveLayer,
                      child: InkWell(
                        splashColor: Colors.black26,
                        onTap: () {},
                        child: Ink.image(
                          image: AssetImage("images/character_portraits/DrEdwardGeorgeArmstrong.png"),
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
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