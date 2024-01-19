import 'package:flutter/material.dart';

class Poem extends StatefulWidget {
  const Poem({super.key});

  @override
  State<Poem> createState() => _PoemState();
}

class _PoemState extends State<Poem> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Poem"),
      ),
      body: Container(
          child: IconButton(
            icon: const Icon(
              Icons.tips_and_updates_rounded,
              color: Colors.yellow,
            ),
            onPressed: () {
              _showMyDialog(context);
            },
          )
      ),
    );
  }
}

Future<void> _showMyDialog(BuildContext context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.brown.shade300,
        title: const Text(
            '10 Little Soldier Boys',
            style: TextStyle(
            fontFamily: 'New Century Schoolbook',
              color: Colors.black,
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
            child: ListBody(
              children: <Widget>[
                Text(
                  'Ten Little Soldier Boys went out to Dine; One choked his little self and then there were nine.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    fontSize: 14.0,
                  ),
                ),
                Text(
                    'Nine  Little Soldier Boys stayed up very late; One overslept himself and then there were eight.\n',
                    style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                  //fontSize: 18.0,
                  ),
                ),
                Text(
                  'Eight  Little Soldier Boys travelling in Devon; One said he’d stay there and then there were seven.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
                Text(
                  'Seven Little Soldier Boys chopping up sticks; One chopped himself in halves and then there were six.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
                Text(
                  'Six  Little Soldier Boys playing with a hive; A bumblebee stung one and then there were five.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
                Text(
                  'Five Little Soldier Boys going through a door; One stubbed his toe and then there were four.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
                Text(
                  'Four Little Soldier Boys going out to sea; A red herring swallowed one and then there were three.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
                Text(
                  'Three Little Soldier Boys walking in the zoo; A big bear hugged one and then there were two.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
                Text(
                  'Two Little Soldier Boys sitting in the sun; One got frizzled up and then there was One.\n',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
                Text(
                  'One  Little Soldier Boy left all alone; He went and hanged himself and then there were none.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                    //fontSize: 18.0,
                  ),
                ),
              ],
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
                  color: Colors.black,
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