import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whodunit/main.dart';

import 'package:whodunit/screens/chats/justice_chat.dart';
import 'package:whodunit/screens/chats/vera_chat.dart';
import 'package:whodunit/screens/chats/philip_chat.dart';
import 'package:whodunit/screens/chats/emily_chat.dart';
import 'package:whodunit/screens/chats/john_chat.dart';
import 'package:whodunit/screens/chats/edward_chat.dart';
import 'package:whodunit/screens/chats/anthony_chat.dart';
import 'package:whodunit/screens/chats/william_chat.dart';
import 'package:whodunit/screens/chats/thomas_chat.dart';
import 'package:whodunit/screens/chats/ethel_chat.dart';
import 'package:whodunit/screens/character_profiles/character_profile_screen.dart';
import 'package:whodunit/screens/poem.dart';
import 'package:whodunit/screens/story_intro.dart';
import 'package:whodunit/screens/story_revisit.dart';
import 'package:whodunit/context_manager.dart';
import 'package:whodunit/screens/character_profiles/user_profile_screen.dart';

import 'package:fuzzywuzzy/fuzzywuzzy.dart';

import 'package:whodunit/screens/congratulations_screen.dart';
import 'package:whodunit/screens/game_over_screen.dart';

class LivingRoom extends StatefulWidget {
  const LivingRoom({super.key, required this.title});

  final String title;

  @override
  State<LivingRoom> createState() => _LivingRoomState();
}

//show overlay on startup
void showOverlay(BuildContext context){
  OverlayState overlayState = Overlay.of(context);
  late OverlayEntry overlayEntry;
  overlayEntry = OverlayEntry(builder: (context){
    return Stack(
        children: <Widget>[
          GestureDetector(
              onTap: () {
                overlayEntry.remove();
              },
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                ),
              )
          ),
          Positioned.fill(
              bottom: 300,
              child: GestureDetector(
                onTap: () {
                  overlayEntry.remove();
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => const UserProfileScreen()));
                },
                child: Align(
                    alignment: Alignment.center,
                    child: Image.asset('lib/images/overlays/overlay-game-intro.png', width: .70 * MediaQuery.of(context).size.width,)
                ),
              )
          ),
          Center(
            child: SizedBox(
              width: 110.0,
              height: 110.0,
              child: Center(
                child: Opacity(
                  opacity: 0.2,
                  child: GestureDetector(
                    onTap: () {
                      overlayEntry.remove();
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const UserProfileScreen()));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.yellow,
                        border: Border.all(
                          color: Colors.yellow,
                          width: 4.0,
                        ),
                        borderRadius: const BorderRadius.all(Radius.circular(100)),
                      ),
                    ),
                  ),
                ),
              ),
            ),),
        ]

    );

  });
  overlayState.insert(overlayEntry);
}

//check if the screen is run the first time
late SharedPreferences preferences;

displayOverlay() async {
  preferences = await SharedPreferences.getInstance();
  bool? overlayVisibilityStatus = preferences.getBool('displayOverlay');

  if(overlayVisibilityStatus == null) {
    preferences.setBool('displayOverlay', false);
    return true;
  }
  return false;
}

/*void resetChats() async {
  var collection = FirebaseFirestore.instance.collection('$uuid-messages-justice');
  var snapshots = await collection.get();
  for (var doc in snapshots.docs) {
    await doc.reference.delete();
  }

  collection = FirebaseFirestore.instance.collection('$uuid-messages-vera');
  snapshots = await collection.get();
  for (var doc in snapshots.docs) {
    await doc.reference.delete();
  }

  collection = FirebaseFirestore.instance.collection('$uuid-messages-edward');
  snapshots = await collection.get();
  for (var doc in snapshots.docs) {
    await doc.reference.delete();
  }

  collection = FirebaseFirestore.instance.collection('$uuid-messages-emily');
  snapshots = await collection.get();
  for (var doc in snapshots.docs) {
    await doc.reference.delete();
  }

  collection = FirebaseFirestore.instance.collection('$uuid-messages-philip');
  snapshots = await collection.get();
  for (var doc in snapshots.docs) {
    await doc.reference.delete();
  }

  collection = FirebaseFirestore.instance.collection('$uuid-messages-thomas');
  snapshots = await collection.get();
  for (var doc in snapshots.docs) {
    await doc.reference.delete();
  }

  collection = FirebaseFirestore.instance.collection('$uuid-messages-william');
  snapshots = await collection.get();
  for (var doc in snapshots.docs) {
    await doc.reference.delete();
  }

}*/

void setCurrentMessagesCountOfAllChatsAfterRestartGame() {
  currentMessagesCountOfAllChats = 0;

  thomasDead = false;
  emilyDead = false;
  justiceDead = false;
  edwardDead = false;
  williamDead = false;
  philipDead = false;
  veraDead = false;
}

class _LivingRoomState extends State<LivingRoom> {

  bool _isReset = true;
  bool _isLoaded = true;

  void loadDatabase () async {
    setState(() {
      _isLoaded = false;
    });

    FirebaseFirestore.instance.collection('$uuid-messages-justice').orderBy("createdAt", descending: true);
    currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-justice').get().then((value) => value.size);

    FirebaseFirestore.instance.collection('$uuid-messages-vera').orderBy("createdAt", descending: true);
    currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-vera').get().then((value) => value.size);

    FirebaseFirestore.instance.collection('$uuid-messages-edward').orderBy("createdAt", descending: true);
    currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-edward').get().then((value) => value.size);

    FirebaseFirestore.instance.collection('$uuid-messages-emily').orderBy("createdAt", descending: true);
    currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-emily').get().then((value) => value.size);

    FirebaseFirestore.instance.collection('$uuid-messages-philip').orderBy("createdAt", descending: true);
    currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-philip').get().then((value) => value.size);

    FirebaseFirestore.instance.collection('$uuid-messages-thomas').orderBy("createdAt", descending: true);
    currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-thomas').get().then((value) => value.size);

    FirebaseFirestore.instance.collection('$uuid-messages-william').orderBy("createdAt", descending: true);
    currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-william').get().then((value) => value.size);

    currentMessagesCountOfAllChats = (currentMessagesCountOfAllChats / 2).round();

    setCurrentContext(true);

    //  await Future.delayed(Duration(seconds: 3));

    setState(() {
      _isLoaded = true;
    });
  }

  void resetChats() async {

    setState(() {
      _isReset = false;
    });

    var collection = FirebaseFirestore.instance.collection('$uuid-messages-justice');
    var snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    collection = FirebaseFirestore.instance.collection('$uuid-messages-vera');
    snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    collection = FirebaseFirestore.instance.collection('$uuid-messages-edward');
    snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    collection = FirebaseFirestore.instance.collection('$uuid-messages-emily');
    snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    collection = FirebaseFirestore.instance.collection('$uuid-messages-philip');
    snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    collection = FirebaseFirestore.instance.collection('$uuid-messages-thomas');
    snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    collection = FirebaseFirestore.instance.collection('$uuid-messages-william');
    snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    setState(() {
      _isReset = true;
    });

  }



  // GlobalKey to uniquely identify the Scaffold for showing SnackBars
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<State> _overlayKey = GlobalKey<State>();

  // Show a SnackBar to indicate that the game is restarted
  void showRestartSnackBar() {
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Game restarted'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  void initState() {
    //check if the screen is launched for the first time

    displayOverlay().then((status) {
      if(status){
        showOverlay(context);
      }
    });
    /*
    WidgetsBinding.instance.addPostFrameCallback((_){

      showOverlay(context);

    });
    */
    super.initState();
  }

  final TextEditingController _userInputController = TextEditingController();

  bool isGuessCorrect(String userInput) {

    String mainString = "Justice Wargrave";

    // Convert both strings to uppercase for case-insensitive comparison
    String formattedUserInput = userInput.toLowerCase();
    String formattedMainString = mainString.toLowerCase();

    int similarityRatio = ratio(formattedMainString, formattedUserInput);
    int similarityThreshold = 35;

    //print(similarityRatio);

    return similarityRatio >= similarityThreshold;

  }
  int counter = 0;
  int j = 3;


  void _showGuessOverlay() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          key: _overlayKey,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Who Dun It',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Cracked the case? Type in the name below to see if you are right.',
                style: TextStyle(
                  fontFamily: 'New Century Schoolbook',
                  fontSize: 16.0,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 10.0),
              Text(
                '${j} / 3 guess(es) left',
                style: const TextStyle(
                  fontFamily: 'New Century Schoolbook',
                  fontSize: 16.0,
                  fontWeight: FontWeight.normal,
                  //color: Color.fromRGBO(163, 24, 24, 1.0),
                  color: Colors.yellow,
                ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 20),
              // Add your text field and submit button here
              TextField(
                controller: _userInputController,
                style: const TextStyle(
                  fontFamily: 'New Century Schoolbook',
                  fontSize: 14.0,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter the name of the character',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Cancel Button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close the overlay
                    },
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'New Century Schoolbook',
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    child: ElevatedButton(
                      onPressed: () {
                        // Get the input
                        String userInput = _userInputController.text.trim();
                        if (userInput.isNotEmpty) {
                          var i = ++counter;
                          // String matching
                          bool isCorrect = isGuessCorrect(userInput);

                          _userInputController.clear();
                          Navigator.of(context).pop(); // Close the overlay

                          // Handle based on correctness and counter
                          if (isCorrect) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => CongratulationsScreen()),
                            );
                          } else if (i <= 2) {
                            // Show a new overlay with "Wrong Guess..." message
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  // Customize the appearance as needed
                                  title: const Center(
                                    child: Text(
                                      'Wrong Guess',
                                      style: TextStyle(
                                        fontFamily: 'New Century Schoolbook',
                                      ),
                                    ),
                                  ),
                                  content: Container(
                                    height: 100.0,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Keep playing the game to explore the story further and find more clues.',
                                          style: TextStyle(
                                            fontFamily: 'New Century Schoolbook',
                                            fontSize: 16.0,
                                          ),
                                        ),
                                        const SizedBox(height: 8.0), // Add spacing between the texts
                                        Text(
                                          '${--j} / 3 guess(es) left',
                                          style: const TextStyle(
                                            fontFamily: 'New Century Schoolbook',
                                            fontSize: 16.0,
                                            //color: Color.fromRGBO(163, 24, 24, 1.0),
                                            color: Colors.yellow,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    // "Cancel" button
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.of(context).pop(); // Close the overlay
                                          },
                                          child: const Text(
                                            'Cancel',
                                            style: TextStyle(
                                              fontFamily: 'New Century Schoolbook',
                                              fontSize: 16.0,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                    const Spacer(),
                                    // "Continue" button
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(); // Close the overlay
                                      },
                                      child: const Text(
                                        'Continue',
                                        style: TextStyle(
                                          fontFamily: 'New Century Schoolbook',
                                          fontSize: 16.0,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                      ], //children
                                        ),
                                  ],
                                );
                              },
                            );
                          } else if (i == 3) {
                            counter = 0; // Just for testing, remove later
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => GameOverScreen()),
                            );
                          }
                        } else {
                          // Show a SnackBar if the input is empty
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter a name before submitting.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      child: const Text(
                        'Submit',
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'New Century Schoolbook',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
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

    if(loading == true) {
      loadDatabase();
    }

    void refreshScreen() {
      setState(() {

        if (thomasDead == true) {
          thomasDead = true;
        } else {
          thomasDead = false;
        };

        if (edwardDead == true) {
          edwardDead = true;
        } else {
          edwardDead = false;
        };

        if (emilyDead == true) {
          emilyDead = true;
        } else {
          emilyDead = false;
        };

        if (justiceDead == true) {
          justiceDead = true;
        } else {
          justiceDead = false;
        };

        if (philipDead == true) {
          philipDead = true;
        } else {
          philipDead = false;
        };

        if (veraDead == true) {
          veraDead = true;
        } else {
          veraDead = false;
        };

        if (williamDead == true) {
          williamDead = true;
        } else {
          williamDead = false;
        };

      });

      // Show Guess Overlay after the last character died
      if (veraDead == true) {
        _showGuessOverlay();
      }
    }


       // Justice
    String justiceImage = "lib/images/character_portraits/JudgeJusticeWargrave.png";

    if (justiceDead == true) {
      justiceImage = "lib/images/character_portraits/JudgeJusticeWargrave_DEAD.png";
    }

    // Vera
    String veraImage = "lib/images/character_portraits/VeraClaythorne.png";

    if (veraDead == true) {
      veraImage = "lib/images/character_portraits/VeraClaythorne_DEAD.png";
    }

    // Philip
    String philipImage = "lib/images/character_portraits/PhilipLombard.png";

    if (philipDead == true) {
      philipImage = "lib/images/character_portraits/PhilipLombard_DEAD.png";
    }

    // Emily
    String emilyImage = "lib/images/character_portraits/EmilyBrent.png";

    if (emilyDead == true) {
      emilyImage = "lib/images/character_portraits/EmilyBrent_DEAD.png";
    }

    // Edward
    String edwardImage = "lib/images/character_portraits/DrEdwardGeorgeArmstrong.png";

    if (edwardDead == true) {
      edwardImage = "lib/images/character_portraits/DrEdwardGeorgeArmstrong_DEAD.png";
    }

    // William
    String williamImage = "lib/images/character_portraits/WilliamHenryBlore.png";

    if (williamDead == true) {
      williamImage = "lib/images/character_portraits/WilliamHenryBlore_DEAD.png";
    }

    // Thomas
    String thomasImage = "lib/images/character_portraits/ThomasRogers.png";

    if (thomasDead == true) {
      thomasImage = "lib/images/character_portraits/ThomasRogers_DEAD.png";
    }


    // Show Guess Button
    bool showGuessButton = false;

    if (visibilityGuessButton == true) {
      showGuessButton = true;
    }

    // Show Guess Overlay after the last character died
    /*if (thomasDead == true) {
      _showGuessOverlay();
    }*/





    return Stack (
      children: [
        Scaffold(
          key: _scaffoldKey,
          extendBodyBehindAppBar: true,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0.0,
              automaticallyImplyLeading: false,
              title: Row(
                children: [
                  Container(
                    /*color: Colors.red,*/
                    child: Column(
                      children: [
                        Center(
                          child: Material(
                            color: Colors.transparent,
                            elevation: 0,
                            shape: const CircleBorder(),
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            child: InkWell(
                              /*splashColor: Colors.black26,*/
                              /*onTap: () {
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));
                                    },*/
                              child: Ink.image(
                                image: const AssetImage("lib/images/logo/whodunit-504336.png"),
                                /*height: 100,
                                    width: 100,*/
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // GUESS BUTTON ----------------------------------------------
                  const Spacer(),

                  /*Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.0),
                      border: Border.all(
                        color: Colors.white,
                        width: 1.0,
                      ),
                      gradient: const LinearGradient(
                        colors: [Colors.black, Color(0xFF003626)],
                      ),
                    ),
                    child: */
                  Visibility(
                    visible: showGuessButton,
                    child: IconButton(
                      icon: Image.asset(
                        'lib/images/icons/guess_button.png',
                        width: 38.0,
                        height: 38.0,
                        color: Colors.white,
                      ),
                      onPressed: _showGuessOverlay,
                      padding: const EdgeInsets.only(top: 4.0, right: 12.0),
                      /*style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      ),
                      child: Text(
                        'Guess',
                        style: TextStyle(
                          fontFamily: 'New Century Schoolbook',
                          fontSize: 18.0,
                          fontWeight: FontWeight.normal,
                          color: Colors.white,
                        ),
                      ),*/
                    ),),



                  //const SizedBox(width: 10),

                  // RESTART GAME BUTTON -------------------------------------------------

                  IconButton(
                    icon: const Icon(Icons.refresh, size: 28.0),
                    onPressed: () async {
                      // Show a confirmation dialog
                      bool? shouldRefresh = await showDialog<bool>(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text(
                              'Do you want to restart the game?',
                              style: TextStyle(
                                fontFamily: 'New Century Schoolbook',
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            content: const Text(
                              'This will erase all chat conversations and you will lose all the progress made.',
                              style: TextStyle(
                                fontFamily: 'New Century Schoolbook',
                                fontSize: 16.0,
                                //color: Colors.red,
                              ),
                            ),
                            actions: [
                              Row(
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(); // Close the dialog
                                    },
                                    child: const Text(
                                      'Cancel',
                                      style: TextStyle(
                                        fontFamily: 'New Century Schoolbook',
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.bold,
                                        //color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {
                                      resetChats(); // Restart the game
                                      setCurrentMessagesCountOfAllChatsAfterRestartGame(); //get current message count
                                      visibilityGuessButton = false;
                                      Navigator.of(context).pop();
                                      Future.delayed(Duration.zero, () {
                                        showRestartSnackBar(); // Close the dialog
                                      });
                                    },
                                    child: const Text(
                                      'Restart Game',
                                      style: TextStyle(
                                        fontFamily: 'New Century Schoolbook',
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFC461d),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      );

                      if (shouldRefresh = true) {
                        refreshScreen();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),

          body: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("lib/images/backgrounds/LivingRoom_V2.png"),
                    opacity: 1,
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  /*decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Colors.black.withOpacity(0.2),
                  Colors.black.withOpacity(0.9),
                  Colors.black.withOpacity(0.2),
                ],
                  stops: [0.0, 0.5, 1],
                  begin: Alignment.topCenter,
                ),
              ),*/
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0, 0),
                      colors: [
                        Colors.black.withOpacity(1.0),
                        Colors.black.withOpacity(0.3),
                        Colors.black.withOpacity(0.9),
                      ],
                      radius: 1.0,
                    ),
                  ),


                  child: Stack(
                    children: <Widget>[

                      //DETECTIVE (USER) ICON ---------------------------------------------------------------
                      Center(
                        child: Container(
                          child: FloatingActionButton.large(
                              backgroundColor: Colors.transparent,
                              elevation: 0,
                              child: Container(
                                margin: const EdgeInsets.all(0),
                                padding: const EdgeInsets.all(0),
                                /*color: Colors.red,*/
                                /*margin: EdgeInsets.only(left: 30, top: 35,),*/
                                height: 80,
                                width: 80,
                                /*child: FittedBox(
                                  child: FloatingActionButton(
                                    onPressed: () {
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => Poem()));
                                    },
                                    tooltip: 'Poem',
                                    child: Icon(
                                      Icons.heart_broken,
                                      color: Colors.red,
                                    ),
                                    backgroundColor: Colors.transparent,
                                    /*shape: CircleBorder(),*/
                                  ),
                                ),*/
                                child: Material(
                                  /*color: Color.fromRGBO(0, 109, 91, 1),*/
                                  color: Colors.transparent,
                                  elevation: 8,
                                  shape: const CircleBorder(),
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  child: InkWell(
                                    splashColor: Colors.black26,
                                    /*onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));
                                  }, */
                                    child: Ink.image(
                                      image: const AssetImage("lib/images/icons/detective_v2_3.png"),
                                      height: 60,
                                      width: 60,
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const UserProfileScreen()));
                              }
                          ),
                        ),
                      ),

                      //LIST OF CHARACTER CHATS ---------------------------------------------------------------
                      Container(
                        /*color: Colors.yellow,*/
                        alignment: Alignment.center,
                        /*margin: EdgeInsets.only(top: 100),*/
                        /*margin: EdgeInsets.only(top: 140),*/
                        /*margin: EdgeInsets.only(top: 160),*/
                        /*margin: EdgeInsets.only(top: 100),*/
                        //2nd row
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            //chat list circle
                            Center(
                              child: Container(
                                /*color: Colors.red,*/
                                child: Column(
                                  /*mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,*/
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    //1st row
                                    /*Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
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
                      ],
                    ),*/
                                    //2nd row
                                    Container(
                                      /*color: Colors.pink,*/
                                      margin: const EdgeInsets.only(bottom: 0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(bottom: 0, top: 30),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () {
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => EthelChat()));
                                                      },
                                                      child: Ink.image(
                                                        image: const AssetImage("lib/images/character_portraits/EthelRogers_DEAD.png"),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(bottom: 30),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () async {
                                                        bool refresh = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => JusticeChat()));

                                                        if (refresh == true) {
                                                          refreshScreen();
                                                        }
                                                      },
                                                      child: Ink.image(
                                                        image: AssetImage(justiceImage),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          /*const Spacer(),*/
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(bottom: 0, top: 30),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () async {
                                                        bool refresh = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => VeraChat()));

                                                        if (refresh == true) {
                                                          refreshScreen();
                                                        }
                                                      },
                                                      child: Ink.image(
                                                        image: AssetImage(veraImage),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    //3rd row
                                    Container(
                                      margin: const EdgeInsets.only(top: 0),
                                      /*color: Colors.blue,*/
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(top: 0),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () async {
                                                        bool refresh = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => ThomasChat()));

                                                        if (refresh == true) {
                                                          refreshScreen();
                                                        }
                                                      },
                                                      child: Ink.image(
                                                        image: AssetImage(thomasImage),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 200,
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(top: 0),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () async {
                                                        bool refresh = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => PhilipChat()));

                                                        if (refresh == true) {
                                                          refreshScreen();
                                                        }
                                                      },
                                                      child: Ink.image(
                                                        image: AssetImage(philipImage),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    //4th row
                                    Container(
                                      /*color: Colors.yellow,*/
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(top: 10),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () async {
                                                        bool refresh = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => WilliamChat()));

                                                        if (refresh == true) {
                                                          refreshScreen();
                                                        }
                                                      },
                                                      child: Ink.image(
                                                        image: AssetImage(williamImage),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 200,
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(top: 10),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () async {
                                                        bool refresh = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => EmilyChat()));

                                                        if (refresh == true) {
                                                          refreshScreen();
                                                        }
                                                      },
                                                      child: Ink.image(
                                                        image: AssetImage(emilyImage),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    //5th row
                                    Container(
                                      /*color: Colors.purple,*/
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(top: 0, bottom: 30),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () {
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => AnthonyChat()));
                                                      },
                                                      child: Ink.image(
                                                        image: const AssetImage("lib/images/character_portraits/AnthonyMarston_DEAD.png"),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(top: 30),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () async {
                                                        bool refresh = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => EdwardChat()));

                                                        if (refresh == true) {
                                                          refreshScreen();
                                                        }
                                                      },
                                                      child: Ink.image(
                                                        image: AssetImage(edwardImage),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(top: 0, bottom: 30),
                                            child: Column(
                                              children: [
                                                Center(
                                                  child: Material(
                                                    color: Colors.black,
                                                    elevation: 8,
                                                    shape: const CircleBorder(),
                                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                                    child: InkWell(
                                                      splashColor: Colors.black26,
                                                      onTap: () {
                                                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => JohnChat()));
                                                      },
                                                      child: Ink.image(
                                                        image: const AssetImage("lib/images/character_portraits/GeneralJohnGordonMacarthur_DEAD.png"),
                                                        height: 80,
                                                        width: 80,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    //6th row
                                    /*Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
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
                    ),*/
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      //INTRO BUTTON & POEM BUTTON --------------------------------------------------------------
                      /*Container(
                        child: Row(
                          children: [
                            Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(top: 125, left: 60),
                                  child: Material(
                                    /*color: Color.fromRGBO(0, 109, 91, 1),*/
                                    color: Colors.transparent,
                                    elevation: 8,
                                    /*shape: CircleBorder(),*/
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    child: InkWell(
                                      splashColor: Colors.black26,
                                      onTap: () {
                                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => StoryIntro()));
                                      },
                                      child: Ink.image(
                                        image: AssetImage("lib/images/icons/story_intro_icon2.png"),
                                        height: 85,
                                        width: 85,
                                        fit: BoxFit.scaleDown,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const Spacer(),

                            Column(
                              children: [
                                Container(
                                  child: Material(
                                    color: Colors.transparent,
                                    elevation: 8,
                                    /*shape: CircleBorder(),*/
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    child: InkWell(
                                      splashColor: Colors.black26,
                                      onTap: () {
                                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => Poem()));
                                      },
                                      child: Ink.image(
                                        image: AssetImage("lib/images/icons/poem_icon_5.png"),
                                        height: 70,
                                        width: 70,
                                        fit: BoxFit.scaleDown,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),*/
                    ],
                  ),
                  /*child: Column(
                children: [

                  //APPBAR -----------------------------------------------------------------------------
                  /*Container(
                    /*color: Colors.blue,*/
                    /*margin: EdgeInsets.only(top: 50, left: 20),*/
                    margin: EdgeInsets.only(top: 20, left: 20),
                    //1st row
                    child: Row(
                      children: [
                        Container(
                          /*color: Colors.red,*/
                          child: Column(
                            children: [
                              Center(
                                child: Material(
                                  color: Colors.black,
                                  elevation: 8,
                                  shape: CircleBorder(),
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  child: InkWell(
                                    splashColor: Colors.black26,
                                    /*onTap: () {
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));
                                    },*/
                                    child: Ink.image(
                                      image: AssetImage("lib/images/logo/whodunit-text-logo-v2-light-green-no-safe-area.png"),
                                      /*height: 100,
                                    width: 100,*/
                                      height: 60,
                                      width: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),*/



                  /*Container(
                    /*color: Colors.white,*/
                    child: Row(
                      children: [
                        Column(
                          children: [
                            Container(
                              margin: EdgeInsets.only(top: 125, left: 60),
                              child: Material(
                                /*color: Color.fromRGBO(0, 109, 91, 1),*/
                                color: Colors.transparent,
                                elevation: 8,
                                /*shape: CircleBorder(),*/
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                child: InkWell(
                                  splashColor: Colors.black26,
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => StoryIntro()));
                                  },
                                  child: Ink.image(
                                    image: AssetImage("lib/images/icons/story_intro_icon2.png"),
                                    height: 85,
                                    width: 85,
                                    fit: BoxFit.scaleDown,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Column(
                          children: [
                            Container(
                              margin: EdgeInsets.only(top: 125, right: 50),
                              child: Material(
                                /*color: Color.fromRGBO(0, 109, 91, 1),*/
                                color: Colors.transparent,
                                elevation: 8,
                                /*shape: CircleBorder(),*/
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                child: InkWell(
                                  splashColor: Colors.black26,
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Poem()));
                                  },
                                  child: Ink.image(
                                    image: AssetImage("lib/images/icons/poem_icon_5.png"),
                                    height: 70,
                                    width: 70,
                                    fit: BoxFit.scaleDown,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),*/
                ],
              ),*/
                ),
              ),

              //INTRO BUTTON & POEM BUTTON --------------------------------------------------------------
              Container(
                alignment: Alignment.bottomCenter,
                margin: const EdgeInsets.only(bottom: 30),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: Material(
                        color: Colors.transparent,
                        elevation: 8,
                        /*shape: CircleBorder(),*/
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        child: InkWell(
                          splashColor: Colors.black26,
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => const RevisitStory()));
                          },
                          child: Ink.image(
                            image: const AssetImage("lib/images/icons/story_intro_icon2.png"),
                            height: 55,
                            width: 55,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Material(
                        color: Colors.transparent,
                        elevation: 8,
                        /*shape: CircleBorder(),*/
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        child: InkWell(
                          splashColor: Colors.black26,
                          onTap: () {
                            showPoemOverlay(context);
                            //Navigator.of(context).push(MaterialPageRoute(builder: (context) => Poem()));
                          },
                          child: Ink.image(
                            image: const AssetImage("lib/images/icons/poem_icon_5.png"),
                            height: 60,
                            width: 60,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          /*floatingActionButton: FloatingActionButton.large(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => GroupChat()));
            },
            tooltip: 'Group Chat',
            child: const Icon(Icons.groups),
            backgroundColor: Colors.green,
            shape: CircleBorder(),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,*/

          //Button for group chat
          /*floatingActionButton: Center(
            child: Container(
              margin: EdgeInsets.only(left: 32.5, top: 50),
              height: 80,
              width: 80,
              child: FittedBox(
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => GroupChat()));
                  },
                  tooltip: 'Group Chat',
                  child: const Icon(
                      Icons.groups,
                      color: Colors.white,),
                  backgroundColor: Color.fromRGBO(0, 109, 91, 1),
                  shape: CircleBorder(),
                ),
              ),
            ),
          ),*/
          /*floatingActionButton: Container(
            /*color: Colors.blue,*/
            child: Center(
              child: Container(
                margin: EdgeInsets.all(0),
                padding: EdgeInsets.all(0),
                color: Colors.red,
                /*margin: EdgeInsets.only(left: 30, top: 35,),*/
                height: 80,
                width: 80,
                /*child: FittedBox(
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Poem()));
                  },
                  tooltip: 'Poem',
                  child: Icon(
                    Icons.heart_broken,
                    color: Colors.red,
                  ),
                  backgroundColor: Colors.transparent,
                  /*shape: CircleBorder(),*/
                ),
              ),*/
                child: Material(
                  /*color: Color.fromRGBO(0, 109, 91, 1),*/
                  color: Colors.transparent,
                  elevation: 8,
                  shape: CircleBorder(),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: InkWell(
                    splashColor: Colors.black26,
                    /*onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));
                  }, */
                    child: Ink.image(
                      image: AssetImage("lib/images/icons/detective_v1.png"),
                      height: 60,
                      width: 60,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
              ),
            ),
          ),*/
        ),
        if (_isReset == false || _isLoaded == false)
          const Opacity(
            opacity: 0.8,
            child: ModalBarrier(
              dismissible: false,
              color: Colors.black,
            ),
          ),
        if (_isReset == false || _isLoaded == false)
        const Center(
          child: CircularProgressIndicator(),
        ),
      ],
    );
  }
}