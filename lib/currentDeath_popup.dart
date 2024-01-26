import 'package:flutter/material.dart';
import 'package:whodunit/context_manager.dart';



void showCurrentDeathOverlay(BuildContext context, String currentDeath) {

  switch(currentDeath) {
    case "Thomas Rogers died.":
      showCurrentDeathOverlayThomas(context);
      break;
    case "Emily Brent died.":
      showCurrentDeathOverlayEmily(context);
      break;
    case "Justice Wargrave died.":
      showCurrentDeathOverlayJustice(context);
      break;
    case "Edward Armstrong died.":
      showCurrentDeathOverlayEdward(context);
      break;
    case "William Blore died.":
      showCurrentDeathOverlayWilliam(context);
      break;
    case "Philip Lombard died.":
      showCurrentDeathOverlayPhilip(context);
      break;
    case "Vera Claythorne died.":
      showCurrentDeathOverlayVera(context);
      break;
  }

}


void refreshThomasChat() {
  if (thomasDead == true) {
    thomasDead = true;
  } else {
    thomasDead = false;
  };
}


bool? shouldRefreshThomasChat = false;

Future<bool?> showCurrentDeathOverlayThomas(BuildContext context) async {
  if (shouldRefreshThomasChat == true) {
    refreshThomasChat();
  }
  return shouldRefreshThomasChat = await showDialog<bool>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color.fromRGBO(163, 24, 24, 1.0),
        title: const Text(
          '“The soldiers! Look! One of us is dead!”',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
        content: const RawScrollbar(
          radius: Radius.circular(25.0),
          thumbVisibility: true,
          thickness: 5,
          thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
          crossAxisMargin: -10,
          //trackVisibility: true,
          child: SingleChildScrollView(
            child: Text(
              "Mr. Rogers was found in the little washhouse across the yard. He had been chopping sticks in preparation for lighting the kitchen fire. The small chopper was still in his hand. A bigger chopper, a heavy affair, was leaning against the"
              "door—the metal of it stained a dull brown. It corresponded only too well"
              "with the deep wound in the back of Rogers’ head…",
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop(thomasDead);
            },
          ),
        ],
      );
    },
  );
}


Future<void> showCurrentDeathOverlayEmily(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color.fromRGBO(163, 24, 24, 1.0),
        title: const Text(
          '“My God, she’s dead!”',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
        content: const RawScrollbar(
          radius: Radius.circular(25.0),
          thumbVisibility: true,
          thickness: 5,
          thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
          crossAxisMargin: -10,
          //trackVisibility: true,
          child: SingleChildScrollView(
            child: Text(
              "The small quiet voice of Mr. Justice Wargrave said:"
              "\n“One more of us acquitted—too late!”"
              "\nArmstrong was bent over the dead woman. He sniffed the lips, shook his head, peered into the eyelids."
              "\nArmstrong’s attention was riveted on a mark on the right side of the neck."
              "\n“That’s the mark of a hypodermic syringe.”",
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

Future<void> showCurrentDeathOverlayJustice(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color.fromRGBO(163, 24, 24, 1.0),
        title: const Text(
          '“Where’s the judge?”',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
        content: const RawScrollbar(
          radius: Radius.circular(25.0),
          thumbVisibility: true,
          thickness: 5,
          thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
          crossAxisMargin: -10,
          //trackVisibility: true,
          child: SingleChildScrollView(
            child: Text(
              "“That’s odd… Thought he came up with us.”"
              "\n“So did I… What about it, doctor, you came up the stairs behind me?”"
              "\nArmstrong, “I thought he was following me … Of course, he’d be bound to go slower than we did. He’s an old man.”"
              "\nMr. Justice Wargrave was sitting in his high-backed chair at the end of the room."
              "\nDr. Armstrong motioned to the others to keep back. He himself walked across and lifted the lifeless hand and felt for the pulse. Then he returned to the others,"
              "\n“He’s been shot….”",
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

Future<void> showCurrentDeathOverlayEdward(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color.fromRGBO(163, 24, 24, 1.0),
        title: const Text(
          '"Armstrong\'s disappeared"',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
        content: const RawScrollbar(
          radius: Radius.circular(25.0),
          thumbVisibility: true,
          thickness: 5,
          thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
          crossAxisMargin: -10,
          //trackVisibility: true,
          child: SingleChildScrollView(
            child: Text(
              'Lombard: “Vanished clean off the island. I tell you, there’s nowhere to hide on this island. It’s as bare as your hand! There’s moonlight outside. As clear as day it is. And he’s not to be found. We’ve searched the house, too. You must have heard us. He’s not here, I tell you. He’s gone—clean vanished, vamoosed….”',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

Future<void> showCurrentDeathOverlayWilliam(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color.fromRGBO(163, 24, 24, 1.0),
        title: const Text(
          '“What was that? It wasn’t an earthquake?”',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
        content: const RawScrollbar(
          radius: Radius.circular(25.0),
          thumbVisibility: true,
          thickness: 5,
          thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
          crossAxisMargin: -10,
          //trackVisibility: true,
          child: SingleChildScrollView(
            child: Text(
              'Vera Claythorne and Philip Lombard walked up the slope to the house. The terrace was peaceful and innocuous-looking in the sunshine.'
              "\nThey found Blore. He was spreadeagled on the stone terrace on the east side, his head crushed and mangled by a great block of white marble.",
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

Future<void> showCurrentDeathOverlayPhilip(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color.fromRGBO(163, 24, 24, 1.0),
        title: const Text(
          '"I did it! I shot him!"',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
        content: const RawScrollbar(
          radius: Radius.circular(25.0),
          thumbVisibility: true,
          thickness: 5,
          thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
          crossAxisMargin: -10,
          //trackVisibility: true,
          child: SingleChildScrollView(
            child: Text(
              'Philip and Vera found Armstrong\'s body washed up on shore. Vera refused to live in fear anymore and shoots Lombard.',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

Future<void> showCurrentDeathOverlayVera(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color.fromRGBO(163, 24, 24, 1.0),
        title: const Text(
          '"And Then There Were None..."',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
        content: const RawScrollbar(
          radius: Radius.circular(25.0),
          thumbVisibility: true,
          thickness: 5,
          thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
          crossAxisMargin: -10,
          //trackVisibility: true,
          child: SingleChildScrollView(
            child: Text(
              'Vera, completely hysterical, climbed up on the chair, her eyes staring in front of her like a sleepwalker\'s...She adjusted the noose round her neck.\nShe did what she had to.\nShe kicked away the chair...',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

