import 'package:flutter/material.dart';
import 'package:whodunit/screens/living_room__home.dart';
import 'package:whodunit/story_paragraphs.dart';
import 'package:whodunit/animated_story_paragraph.dart';

class StoryIntroduction extends StatefulWidget {
  const StoryIntroduction({super.key});

  @override
  State<StoryIntroduction> createState() => _StoryIntroductionState();
}

class _StoryIntroductionState extends State<StoryIntroduction> {
  late List<AnimatedStoryParagraph> _paragraphs;
  int _index = 0;
  bool isPreviousClickable = false;
  bool isNextClickable = true;
  bool _showButton = false;
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    _paragraphs = animatedParagraphs(onTap: () {
      setState(() {
        _counter++;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dialogBuilder(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final animatedParagraph = _paragraphs[_index];
    if(_index != 0) isPreviousClickable = true;
    if(_index == 0) isPreviousClickable = false;
    if(_index == 2) isNextClickable = false;

    return Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/images/backgrounds/background_V2.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, 0),
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.9),
                ],
                radius: 1.0,
              ),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                automaticallyImplyLeading: false,
                centerTitle: true,
                scrolledUnderElevation: 0.0,
                actions: <Widget>[
                  IconButton(
                    icon: const Icon(
                      Icons.tips_and_updates_rounded,
                      color: Colors.yellow,
                    ),
                    onPressed: () {
                      _dialogBuilder(context);
                    },
                  )
                ],
                title: const Text(
                  'The Story',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'New Century Schoolbook',
                  ),
                ),
              ),
              body:
              Stack(
                children: <Widget>[
                  Container(
                      height: .80 * MediaQuery.of(context).size.height,
                      padding: const EdgeInsets.all(16.0),
                      margin: const EdgeInsets.all(16.0),
                      child: RawScrollbar(
                        radius: const Radius.circular(25.0),
                        thumbVisibility: true,
                        thickness: 5,
                        //thumbColor: Color.fromRGBO(121, 111, 93, 1.0),
                        crossAxisMargin: -15,
                        child: CustomScrollView(
                          slivers: [
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: Column(
                                children: <Widget>[
                                  Container(
                                    key: ValueKey(animatedParagraph.id),
                                    child: animatedParagraph.child,
                                  ),
                                  if ((_index == 2 && _counter == 1) || (_index == 2 && _showButton == true))
                                    Container(
                                        alignment: Alignment.bottomCenter,
                                        child: Padding(
                                          padding: const EdgeInsets.fromLTRB(8.0, 16.0, 8.0, 8.0),
                                          child: ElevatedButton.icon(
                                              onPressed: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(builder: (context) =>
                                                  const LivingRoom(title: 'Living Room')),
                                                );
                                              },
                                              /*
                                            style: FilledButton.styleFrom(
                                                backgroundColor: const Color.fromRGBO(
                                                141, 125, 90, 1.0),
                                                foregroundColor: Colors.black87),
                                          */
                                              icon: const Icon(
                                                  Icons.play_arrow_rounded
                                              ),
                                              label: const Text(
                                                  'Play Game',
                                                  style: TextStyle(
                                                    fontFamily: 'New Century Schoolbook',
                                                    fontSize: 20.0,
                                                  )
                                              )
                                          ),
                                        )
                                    )
                                ],
                              ),
                            )
                          ],
                        ),
                      )
                  ),
                  Container(
                      alignment: Alignment.bottomCenter,
                      margin: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Expanded(
                              child: Opacity(
                                  opacity: isPreviousClickable ? 1.0 : 0.5,
                                  child: TextButton(
                                      onPressed: () {
                                        isPreviousClickable ? previousButtonFunction() : null;
                                      },
                                      child: const Text(
                                        'Previous',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontFamily: 'New Century Schoolbook',
                                          fontSize: 20.0,
                                        ),
                                      )
                                  )
                              )
                          ),
                          Expanded(
                              child: Opacity(
                                  opacity: isNextClickable ? 1.0 : 0.5,
                                  child: TextButton(
                                      onPressed: () {
                                        isNextClickable ? nextButtonFunction() : null;
                                      },
                                      child: const Text(
                                        'Next',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontFamily: 'New Century Schoolbook',
                                          fontSize: 20.0,
                                        ),
                                      )
                                  )
                              )
                          ),
                        ],
                      )
                  )
                ],
              ),
            )
        )
    );
  }

  Future<void> previousButtonFunction() async {
    _counter = 0;
    if(_index > 0){
      setState(() {
        _index = --_index % _paragraphs.length;
        if(_index > 0){
          isPreviousClickable = true;
        }
        if(_index != 2){
          isNextClickable = true;
        }
      });
    }
    else {
      isPreviousClickable = false;
    }
  }
  Future<void> nextButtonFunction() async {
    _counter = 0;
    if(_index < 2){
      setState(() {
        _index = ++_index % _paragraphs.length;
      });
    }
    else {
      isNextClickable = false;
    }
    if(_index == 2){
      Future.delayed(const Duration (seconds: 27), (){
        setState(() {
          _showButton = true;
        });
      });
      _showButton = false;
    }
  }
}

Future<void> _dialogBuilder(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        content: const Stack(
          children: <Widget>[
            Text(
              'To skip the animation and see the entire paragraph, '
                  'tap on the animated text.',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontSize: 18.0,
              ),
            ),
          ],
        ),
        title: RichText(
          text: const TextSpan(
            children: [
              WidgetSpan(
                child: Icon(Icons.tips_and_updates_rounded, color: Colors.yellow,),
              ),
              TextSpan(
                text: '  Tip',
                style: TextStyle(
                  fontFamily: 'New Century Schoolbook',
                  fontSize: 20.0,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.left,
        ),
        actions: <Widget>[
          TextButton(
            style: TextButton.styleFrom(
              textStyle: Theme.of(context).textTheme.labelLarge,
            ),
            child: const Text('OK',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                fontSize: 18.0,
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
