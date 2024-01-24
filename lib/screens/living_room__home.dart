import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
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

class LivingRoom extends StatefulWidget {
  const LivingRoom({super.key, required this.title});

  final String title;

  @override
  State<LivingRoom> createState() => _LivingRoomState();
}

void resetChats() async {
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

}

void initializeCurrentMessagesCountOfAllChats() async {
  currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-justice').get().then((value) => value.size);
  currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-vera').get().then((value) => value.size);
  currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-edward').get().then((value) => value.size);
  currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-emily').get().then((value) => value.size);
  currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-philip').get().then((value) => value.size);
  currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-thomas').get().then((value) => value.size);
  currentMessagesCountOfAllChats += await FirebaseFirestore.instance.collection('$uuid-messages-william').get().then((value) => value.size);

  currentMessagesCountOfAllChats = (currentMessagesCountOfAllChats / 2).round();
}

void setCurrentMessagesCountOfAllChatsAfterRestartGame() {
  currentMessagesCountOfAllChats = 0;
}

class _LivingRoomState extends State<LivingRoom> {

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

  void _showGuessOverlay() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          key: _overlayKey,
          backgroundColor: Colors.black,
          iconPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
            side: BorderSide(
              color: Colors.white,
              width: 0.5,
            ),
          ),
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
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                child: Text(
                  'Make a guess if you know who the killer is. Remember! You only have 3 tries.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontSize: 16.0,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
              const SizedBox(height: 20),
              // Add your text field and submit button here
              TextField(
                controller: _userInputController,
                style: const TextStyle(
                  fontFamily: 'New Century Schoolbook',
                  fontSize: 16.0,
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
                  const Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.0),
                      border: Border.all(
                        color: Colors.white,
                        width: 1.0,
                      ),
                      /* gradient: const LinearGradient(
                          colors: [Colors.black, Color(0xFF003626)],
                        ),*/
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        //Get the input


                        String userInput = _userInputController.text;
                        var i = ++ counter;
                        //string matching
                        bool isCorrect = isGuessCorrect(userInput);

                        _userInputController.clear();
                        Navigator.of(context).pop(); // Close the overlay

                        // Handle based on correctness and counter
                        if (isCorrect) {
                          // Show a new screen with "Congratulations..." message
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                // Customize the appearance as needed
                                title: const Text('Congratulations!'),
                                content: const Text('You cracked the case!'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(); // Close the overlay
                                      // TODO: Handle "Reveal Story" button logic
                                    },
                                    child: const Text('Reveal Story'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(); // Close the overlay
                                      resetChats(); // Call the function to reset the game
                                    },
                                    child: const Text('Play Again'),
                                  ),
                                ],
                              );
                            },
                          );
                        } else {
                          if (counter <= 2) {
                            // Show a new overlay with "Wrong Guess..." message
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  // Customize the appearance as needed
                                  title: const Text('Wrong Guess'),
                                  content: Text('Keep playing the game to find more clues. no of tries: $i'),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(); // Close the overlay
                                        // TODO: Handle "Continue" button logic
                                      },
                                      child: const Text('Continue'),
                                    ),
                                  ],
                                );
                              },
                            );
                          } else if (counter == 3) {
                            // Show a new screen with "Game Over..." message
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  // Customize the appearance as needed
                                  title: const Text('Game Over'),
                                  content: const Text('You have used all your attempts.'),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(); // Close the overlay
                                        // TODO: Handle "Reveal Story" button logic
                                      },
                                      child: const Text('Reveal Story'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(); // Close the overlay
                                        resetChats(); // Call the function to reset the game
                                      },
                                      child: const Text('Play Again'),
                                    ),
                                  ],
                                );
                              },
                            );
                          }
                        }
                        /*
                        //TODO add the function with the win/lose overlays
                        // _showResultsOverlay(isCorrect);
                        //_updateGuessOverlay(context, userInput);
                        if(isCorrect){
                          //TODO dismiss existing overlay and create a new screen with text "Congrats.." and two buttons 'Reveal Story' and 'Play Again in the center

                        } else {
                          if(counter <= 2) {
                            //TODO on a new overlay display the message "Wrong Guess.." with a button to dismiss the overlay
                          }
                          else if (counter == 3){
                            //TODO dismiss existing overlay and create a new screen with text "Game Over.." and two buttons 'Reveal Story' and 'Play Again' in the center
                          }

                        }

                       */
                      },
                      style: ElevatedButton.styleFrom(
                        primary: Colors.transparent,
                        // Set background color to transparent
                        elevation: 0, // Set elevation to zero
                      ),
                      child: const Text(
                        'Submit',
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'New Century Schoolbook', // Set text color to white
                          // Add any additional text style properties as needed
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

  /*void _updateGuessOverlay(BuildContext context, String userInput) {
    // Use the GlobalKey to find the overlay context
    BuildContext? overlayContext = _overlayKey.currentContext;
    // Check if the overlay context is not null
    if (_overlayContext != null) {
      // Update the content of the existing overlay
      showDialog(
        context: _overlayContext!,
        builder: (BuildContext context) {
          return AlertDialog(
            // ... existing overlay content
            // Update the content with the new userInput
          );
        },
      );
    }
  }*/

  /*void _showResultsOverlay(bool isCorrect) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.black,
        iconPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
          side: BorderSide(
            color: Colors.white,
            width: 0.5,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                //TODO add if statement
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
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
              child: Text(
                //TODO add if statement
                'Make a guess if you know who the killer is. Remember! You only have 3 tries.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontSize: 16.0,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.justify,
              ),
            ),
             const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Spacer(),
                //TODO add another button
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.0),
                    border: Border.all(
                      color: Colors.white,
                      width: 1.0,
                    ),
                    /* gradient: const LinearGradient(
                          colors: [Colors.black, Color(0xFF003626)],
                        ),*/
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      //Navigator.of(context).pop(); // Close the overlay
                    },
                    style: ElevatedButton.styleFrom(
                      primary: Colors.transparent, // Set background color to transparent
                      elevation: 0, // Set elevation to zero
                    ),
                    child: const Text(
                      'Submit',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'New Century Schoolbook',// Set text color to white
                        // Add any additional text style properties as needed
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
  } */



  /*void _showUserInputOverlay(String userInput) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          iconPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
            side: BorderSide(
              color: Colors.white,
              width: 0.5,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'User Input',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                child: Text(
                  'User Input: $userInput',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontSize: 16.0,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close the overlay
                    },
                    style: ElevatedButton.styleFrom(
                      primary: Colors.transparent, // Set background color to transparent
                      elevation: 0, // Set elevation to zero
                    ),
                    child: const Text(
                      'OK',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'New Century Schoolbook', // Set text color to white
                        // Add any additional text style properties as needed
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
*/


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


              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.0),
                  border: Border.all(
                      color: Colors.white,
                      width: 0.5),
                  gradient: const LinearGradient(
                    colors: [Colors.black, Color(0xFF003626)],
                  ),
                ),
                child: TextButton(
                    onPressed: _showGuessOverlay,
                    child: const Padding(
                      padding: EdgeInsets.only(left: 4.0, right: 4.0),
                      child: Text(
                          'Guess',
                          style: TextStyle(
                            fontFamily: 'New Century Schoolbook',
                            fontSize: 16.0,
                            fontWeight: FontWeight.normal,
                            color: Colors.white,
                          ),
                        ),
                    ),
                ),
              ),

              const SizedBox(width: 10),

              // RESTART GAME BUTTON -------------------------------------------------

              IconButton(
                icon: const Icon(Icons.refresh, size: 28.0),
                onPressed: () {
                  // Show a confirmation dialog
                  showDialog(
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
                                    color: Colors.redAccent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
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
                                                    image: const AssetImage("lib/images/character_portraits/EthelRogers.png"),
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
                                                  onTap: () {
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => JusticeChat()));
                                                  },
                                                  child: Ink.image(
                                                    image: const AssetImage("lib/images/character_portraits/JudgeJusticeWargrave.png"),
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
                                                  onTap: () {
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => VeraChat()));
                                                  },
                                                  child: Ink.image(
                                                    image: const AssetImage("lib/images/character_portraits/VeraClaythorne.png"),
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
                                                  onTap: () {
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => ThomasChat()));
                                                  },
                                                  child: Ink.image(
                                                    image: const AssetImage("lib/images/character_portraits/ThomasRogers.png"),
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
                                                  onTap: () {
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => PhilipChat()));
                                                  },
                                                  child: Ink.image(
                                                    image: const AssetImage("lib/images/character_portraits/PhilipLombard.png"),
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
                                                  onTap: () {
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => WilliamChat()));
                                                  },
                                                  child: Ink.image(
                                                    image: const AssetImage("lib/images/character_portraits/WilliamHenryBlore.png"),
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
                                                  onTap: () {
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => EmilyChat()));
                                                  },
                                                  child: Ink.image(
                                                    image: const AssetImage("lib/images/character_portraits/EmilyBrent.png"),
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
                                                    image: const AssetImage("lib/images/character_portraits/AnthonyMarston.png"),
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
                                                  onTap: () {
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => EdwardChat()));
                                                  },
                                                  child: Ink.image(
                                                    image: const AssetImage("lib/images/character_portraits/DrEdwardGeorgeArmstrong.png"),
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
                                                    image: const AssetImage("lib/images/character_portraits/GeneralJohnGordonMacarthur.png"),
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
    );
  }
}