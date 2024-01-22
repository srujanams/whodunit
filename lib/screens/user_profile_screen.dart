import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      Container(
        margin: const EdgeInsets.all(0),
        child: CustomScrollView(
            slivers: [
        SliverAppBar(
        expandedHeight: MediaQuery.of(context).size.height / 2,
        pinned: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        flexibleSpace: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'lib/images/icons/detective_v2_3.png',
                fit: BoxFit.scaleDown,
              ),
            ),
          ],
        ),
      ),

      SliverToBoxAdapter(
        child: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
          // Introduction Section
          const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'This is how the game works',
            style: TextStyle(
              fontFamily: 'New Century Schoolbook',
              color: Colors.white,
              fontSize: 26.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(12.0),
          child: Text(
            'Immerse yourself as the lead detective investigating a series of mysterious murders on Soldier Island to find out who the killer is.',
            style: TextStyle(
              fontFamily: 'New Century Schoolbook',
              color: Colors.white,
              fontSize: 18.0,
            ),
          ),
        ),

        // Chats Section
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Chats',
            style: TextStyle(
              fontFamily: 'New Century Schoolbook',
              color: Colors.white,
              fontSize: 28.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
         Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // First set of images and text
              Row(
                children: [
                  // Round Image 1
                  CircleAvatar(
                    backgroundImage:
                    AssetImage('lib/images/character_portraits/VeraClaythorne.png'),
                    radius: 40.0,
                  ),
                  SizedBox(width: 20),
                  // Round Image 2
                  CircleAvatar(
                    backgroundImage: AssetImage(
                        'lib/images/character_portraits/JudgeJusticeWargrave.png'),
                    radius: 40.0,
                  ),

                  // Additional round images go here...

                ],
              ),
              SizedBox(height: 20),
              // Text for the first set of images goes here.
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Engage in chat conversations with the characters, each harboring their own secrets and suspicions.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
              ),
              //TODO add the image of chat interface
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Image.asset(
                      'lib/images/icons/chat_interface.png',
                    ),
                  SizedBox(height: 10),
                  Text(
                  'Use the chat interface to ask specific questions and uncover information about the characters\' past.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
                ],
              ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Remember, you can only send a limited number of messages (upto 5) before the next crime occurs so choose your questions wisely.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(8.0),
                child:  Column(
                    children: [
                      Image.asset(
                        'lib/images/icons/char_profile.png',
                ),
                SizedBox(height: 10),
                Text(
                  'Click on character names within the chat to access detailed profiles. Understand their backgrounds, motives, and possible involvements in the crimes.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
                ],
              ),
              ),

              SizedBox(height: 20),

              // Second set of images and text
              //TODO update the icons to that of dead characters - w the banner
              Row(
                children: [
                  // Round Image 1
                  CircleAvatar(
                    backgroundImage: AssetImage(
                        'lib/images/character_portraits/EthelRogers.png'),
                    radius: 40.0,
                  ),
                  SizedBox(width: 20),
                  // Round Image 2
                  CircleAvatar(
                    backgroundImage: AssetImage(
                        'lib/images/character_portraits/AnthonyMarston.png'),
                    radius: 40.0,
                  ),
                  SizedBox(width: 20),
                  // Round Image 3
                  CircleAvatar(
                    backgroundImage: AssetImage(
                        'lib/images/character_portraits/GeneralJohnGordonMacarthur.png'),
                    radius: 40.0,
                  ),
                ],
              ),
              SizedBox(height: 20),
              // Text for the second set of images goes here.
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Even though you can\'t chat with the departed characters, check their profiles for hidden secrets and clues.',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Clues Section------------------------------------------------------
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Clues',
                style: TextStyle(
                  fontFamily: 'New Century Schoolbook',
                  color: Colors.white,
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              // Image 1
                Row(
                  children: [
                    Image.asset(
                    'lib/images/icons/story_intro_icon2.png',
                    height: 60.0,
                    width: 60.0,
                  ),
                  SizedBox(width: 10),
                    const Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Click on the story icon to uncover narrative clues that might hold the key to solving the mystery.',
                        style: TextStyle(
                          fontFamily: 'New Century Schoolbook',
                          color: Colors.white,
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              // Second set of image and text
              Row(
                children: [
                  // Image 2
                  Image.asset(
                    'lib/images/icons/poem_icon_5.png',
                    height: 60.0,
                    width: 60.0,
                  ),
                  SizedBox(width: 10),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Explore the poem icon to unravel poetic clues that might hold the key to solving the mystery.',
                        style: TextStyle(
                          fontFamily: 'New Century Schoolbook',
                          color: Colors.white,
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Win/Lose Section------------------------------------------------------------

                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Other',  //TODO choose a better name
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      color: Colors.white,
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image 1
                      Row(
                        children: [
                          Image.asset(
                            //TODO add the right image
                            'lib/images/logo/whodunit-504336.png',
                            height: 60.0,
                            width: 60.0,
                          ),
                          SizedBox(width: 10),
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Ready to make a guess? Click on this button and type in the name of the character who did it. You have 3 tries to make the right guess.',
                                style: TextStyle(
                                  fontFamily: 'New Century Schoolbook',
                                  color: Colors.white,
                                  fontSize: 16.0,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      // Second set of image and text
                      Row(
                        children: [
                          // Image 2
                          Image.asset(
                            //TODO add the right image
                            'lib/images/logo/whodunit-504336.png',
                            height: 60.0,
                            width: 60.0,
                          ),
                          SizedBox(width: 10),
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Click on this button to lose all progress in the game and to start from the beginning.',
                                style: TextStyle(
                                  fontFamily: 'New Century Schoolbook',
                                  color: Colors.white,
                                  fontSize: 16.0,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),


          /*const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Win/Lose',
              style: TextStyle(
                fontFamily: 'New Century Schoolbook',
                color: Colors.white,
                fontSize: 28.0,
                fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Make the right guess and you win. You have three attempts to crack the case.',
            style: TextStyle(
              fontFamily: 'New Century Schoolbook',
              color: Colors.white,
                      fontSize: 16.0,
                    ),
                  ),
                ), */





              ],
            ),
          ),
            ),
            ],
        ),
      ),
    ]));
  }
}
