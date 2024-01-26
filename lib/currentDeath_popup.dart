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
          '!!! ATTENTION !!!',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
              'Thomas Rogers died.',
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
          '!!! ATTENTION !!!',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
              'Emily Brent died.',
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
          '!!! ATTENTION !!!',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
              'Justice Wargrave has died',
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
          '!!! ATTENTION !!!',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
              'Edward Armstrong died.',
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
          '!!! ATTENTION !!!',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
              'William Blore died.',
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
          '!!! ATTENTION !!!',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
              'Philip Lombard died.',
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
          '!!! ATTENTION !!!',
          style: TextStyle(
            fontFamily: 'New Century Schoolbook',
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
              'Vera Claythorne died.',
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

