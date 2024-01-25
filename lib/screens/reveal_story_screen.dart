import 'package:flutter/material.dart';

class StoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Center(
            child: Text(
                'A letter from ...',
            style: TextStyle(
              fontFamily: 'New Century Schoolbook',
            ),
            ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Stack(
        children: [
        Image.asset(
        'lib/images/backgrounds/background_V2.png',
        fit: BoxFit.cover,
        height: double.infinity,
        width: double.infinity,
      ),
      Container(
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
      ),
      RevealStoryWidget(),
      ],
      ),
    );
  }
}

class RevealStoryWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop(); // Close the reveal story screen on tap
      },
      child: Scrollbar(
        thumbVisibility: true,
        thickness: 3.0,
        radius: Radius.circular(4.0),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: const Material(
            color: Colors.transparent,
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 12.0),
                  Text(
                    'Dear reader,',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'From youth, I grappled with contradictions—finding sadistic delight in death, yet harboring a strong sense of justice. The legal profession satisfied my instincts. ',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 12.0),
                  Text(
                    'A conversation with a doctor about the difficulty of proving murders inspired my grand plan, triggered by a case he mentioned.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'That was the beginning of the whole thing.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 12.0),
                  Text(
                    'A childhood rhyme, the ten little soldier boys, returned to me—the inexorable diminishment, the sense of inevitability, captivating me as a two-year-old.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'I began, secretly, to collect victims…',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 12.0),
                  Text(
                    'I carefully planned the order of death among my guests, taking into account their varying degrees of guilt. ',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'I easily acquired potassium cyanide, commonly used  for wasp control. Having it on hand, I discreetly added it to Marston\'s nearly empty glass during the tense aftermath of the gramophone recital.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'In recent bouts of pain, I received a sleeping draught—Chloral Hydrate. I discreetly accumulated a lethal amount. When Rogers brought brandy for his wife, I seized the opportunity and added the substance to the brandy on a nearby table. ',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'General Macarthur met his death quite painlessly. He did not hear me come up behind him. ',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'According to my plan I selected Dr. Armstrong to be my ally. All his suspicions were directed against Lombard and I pretended to concur in these.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'I killed Rogers the next morning. He was chopping sticks for lighting the fire and did not hear me approach.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'At breakfast I slipped my last dose of chloral into Miss Brent’s coffee when I was refilling her cup. A little while later—she was nearly unconscious and it was easy to inject a strong solution of cyanide into her. The bumble bee business was really rather childish—but somehow, you know, it pleased me.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'I then hinted to Armstrong our need to execute our plan. The scheme was to stage my apparent death. The dim candlelight masked any scrutiny, and Armstrong was the only one who closely inspected me.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'It worked perfectly. Miss Claythorne screamed the house down when she found the seaweed which I had thoughtfully arranged in her room. They all rushed up, and I took up my pose of a murdered man.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'I had a rendezvous with Armstrong outside the house at a quarter to two. I took him up a little way behind the house on the edge of the cliff. He leant right over. A quick vigorous push sent him off his balance and splash into the heaving sea below.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'When Blore came up alone I had the big marble clock poised ready. Exit Blore…',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'From my window I saw Vera Claythorne shoot Lombard. ',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'I then set the stage in her bedroom. It was an interesting psychological experiment. Would the consciousness of her own guilt,  together with the hypnotic suggestion of the surroundings, to cause her to take her own life? I thought it would. I was right. Vera Claythorne hanged herself.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 26.0),
                  Text(
                    'And now?',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 12.0),
                  Text(
                    'I shall finish writing this.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'But, why? ',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'It was my ambition to invent a murder mystery that no one could solve or, maybe you did solve it.  But no artist, I now realize, can be satisfied with art alone. ',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    'I have, let me confess it in all humility, a pitiful human wish that someone should know just how clever I have been…',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 24.0),
                  /*Text(
                    'Signed:',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                    ),
                  ),*/
                  Text(
                    '- Lawrence Wargrave',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 18.0,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 12.0),

                  // Add more story content as needed
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RevealStoryPageRoute<T> extends MaterialPageRoute<T> {
  RevealStoryPageRoute({required WidgetBuilder builder, RouteSettings? settings})
      : super(builder: builder, settings: settings);

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    const begin = Offset(1.0, 0.0); // Start the transition from the right
    const end = Offset.zero;
    const curve = Curves.easeInOutCirc;

    var curveTween = CurveTween(curve: curve);
    var tween = Tween(begin: begin, end: end).chain(curveTween);

    var offsetAnimation = animation.drive(tween);

    return SlideTransition(position: offsetAnimation, child: child);
  }
}
