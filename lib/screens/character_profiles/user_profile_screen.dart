import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({Key? key});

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
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: const Alignment(0, 0),
                              colors: [
                                Colors.black.withOpacity(0.0),
                                Colors.black.withOpacity(0.6),
                              ],
                              radius: 1.0,
                            ),
                          ),
                        ),
                        /*Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5), // Adjust overlay opacity as needed
                              ],
                            ),
                          ),
                        ), */
                      ),
                    ],
                  ),
                  //backgroundColor: Colors.transparent, // Set the background color to transparent
                  iconTheme: const IconThemeData(color: Colors.white), // Icon color
                  //titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white), // Title text style
                ),
                SliverToBoxAdapter(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Introduction Section
                          const Center(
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
                          const SizedBox(height: 15),
                          const Text(
                            "Dive into the role of the lead detective tasked with unraveling a string of mysterious murders on Soldier Island.",
                            style: TextStyle(
                              fontFamily: 'New Century Schoolbook',
                              color: Colors.white,
                              fontSize: 18.0,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                          const SizedBox(height: 25),
                          // Chats Section
                          const Text(
                            'Chats',
                            style: TextStyle(
                              fontFamily: 'New Century Schoolbook',
                              color: Colors.white,
                              fontSize: 28.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // First set of images and text
                              const Row(
                                children: [
                                  // Round Image 1
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      'lib/images/character_portraits/VeraClaythorne.png',
                                    ),
                                    radius: 40.0,
                                  ),
                                  SizedBox(width: 20),
                                  // Round Image 2
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      'lib/images/character_portraits/JudgeJusticeWargrave.png',
                                    ),
                                    radius: 40.0,
                                  ),
                                  SizedBox(width: 20),
                                  // Round Image 3
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      'lib/images/character_portraits/DrEdwardGeorgeArmstrong.png',
                                    ),
                                    radius: 40.0,
                                  ),
                                  SizedBox(width: 20.0),
                                  Padding(
                                    padding: EdgeInsets.only(top: 48.0),
                                    child: Text(
                                      '. . .',
                                      style: TextStyle(
                                        fontFamily: 'New Century Schoolbook',
                                        color: Colors.white,
                                        fontSize: 24.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(height: 15),
                              // Text for the first set of images goes here.
                              const Text(
                                'Engage in chat conversations with the characters, each harboring their own secrets and suspicions.',
                                style: TextStyle(
                                  fontFamily: 'New Century Schoolbook',
                                  color: Colors.white,
                                  fontSize: 18.0,
                                ),
                                textAlign: TextAlign.justify,
                              ),
                              const SizedBox(height: 40.0),
                              // Chat Interface Image
                              Column(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.white.withOpacity(0.2), // Shadow color
                                          spreadRadius: 2, // Spread radius
                                          blurRadius: 5, // Blur radius
                                          offset: Offset(0, 3), // Offset in x and y directions
                                        ),
                                      ],
                                  ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.asset(
                                        'lib/images/icons/chat_interface.png',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  const Text(
                                    'Use the chat interface to ask specific questions and thereby, gathering information and clues for your investigation.',
                                    style: TextStyle(
                                      fontFamily: 'New Century Schoolbook',
                                      color: Colors.white,
                                      fontSize: 18.0,
                                    ),
                                    textAlign: TextAlign.justify,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              // Additional text
                              Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Remember:',
                                      style: TextStyle(
                                        fontFamily: 'New Century Schoolbook',
                                        color: Colors.white,
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                    SizedBox(height: 8.0), // Adjust the spacing between heading and bullet points
                                    RichText(
                                      textAlign: TextAlign.justify,
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: '• ',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18.0,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                            'You can only send a limited number of messages before the next crime occurs so choose your questions wisely.',
                                            style: TextStyle(
                                              fontFamily: 'New Century Schoolbook',
                                              color: Colors.white,
                                              fontSize: 18.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    RichText(
                                      textAlign: TextAlign.justify,
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: '• ',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18.0,
                                            ),
                                          ),
                                          TextSpan(
                                            text: 'The characters may intentionally mislead you. Don\'t hesitate to question or correct them when necessary.',
                                            style: TextStyle(
                                              fontFamily: 'New Century Schoolbook',
                                              color: Colors.white,
                                              fontSize: 18.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    RichText(
                                      textAlign: TextAlign.justify,
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: '• ',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18.0,
                                            ),
                                          ),
                                          TextSpan(
                                              text: 'At times, characters may choose not to respond, influenced by their personalities. Feel free to initiate another text to prompt a reply.',                                          style: TextStyle(
                                              fontFamily: 'New Century Schoolbook',
                                              color: Colors.white,
                                              fontSize: 18.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 40.0),
                              // Character Profile Image
                              Column(
                                children: [
                                  Image.asset(
                                    'lib/images/icons/char_profile.png',
                                  ),
                                  const SizedBox(height: 15),
                                  const Text(
                                    'Click on character names or info button within the chat to access detailed profiles. Understand their backgrounds, motives, and possible involvements in the crimes.',
                                    style: TextStyle(
                                      fontFamily: 'New Century Schoolbook',
                                      color: Colors.white,
                                      fontSize: 18.0,
                                    ),
                                    textAlign: TextAlign.justify,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 40.0),
                              // Second set of images and text
                              const Row(
                                children: [
                                  // Round Image 1
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      'lib/images/character_portraits/EthelRogers_DEAD.png',
                                    ),
                                    radius: 40.0,
                                  ),
                                  SizedBox(width: 20),
                                  // Round Image 2
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      'lib/images/character_portraits/AnthonyMarston_DEAD.png',
                                    ),
                                    radius: 40.0,
                                  ),
                                  SizedBox(width: 20),
                                  // Round Image 3
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      'lib/images/character_portraits/GeneralJohnGordonMacarthur_DEAD.png',
                                    ),
                                    radius: 40.0,
                                  ),
                                  SizedBox(width: 20.0),
                                  Padding(
                                    padding: EdgeInsets.only(top: 48.0),
                                    child: Text(
                                      '. . .',
                                      style: TextStyle(
                                        fontFamily: 'New Century Schoolbook',
                                        color: Colors.white,
                                        fontSize: 24.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(height: 15),
                              // Text for the second set of images goes here.
                              const Text(
                                'Even though you can\'t chat with the departed characters, check their profiles for hidden secrets and clues.',
                                style: TextStyle(
                                  fontFamily: 'New Century Schoolbook',
                                  color: Colors.white,
                                  fontSize: 18.0,
                                ),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                          const SizedBox(height: 40.0),
                          // Clues Section
                          const Text(
                            'Clues',
                            style: TextStyle(
                              fontFamily: 'New Century Schoolbook',
                              color: Colors.white,
                              fontSize: 28.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Column(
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
                                  const SizedBox(width: 10),
                                  const Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                         'Click on this \'Story\' icon to reveal narrative cues that may unveil the key to solving the puzzle.',                                        style: TextStyle(
                                          fontFamily: 'New Century Schoolbook',
                                          color: Colors.white,
                                          fontSize: 16.0,
                                        ),
                                        textAlign: TextAlign.justify,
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
                                  const SizedBox(width: 10),
                                  const Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        'Delve into this \'Poem\' icon to decipher poetic hints that could unlock the mystery.',                                        style: TextStyle(
                                          fontFamily: 'New Century Schoolbook',
                                          color: Colors.white,
                                          fontSize: 16.0,
                                        ),
                                        textAlign: TextAlign.justify,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 40.0),

                          // Other Section
                          const Text(
                            'Other',
                            style: TextStyle(
                              fontFamily: 'New Century Schoolbook',
                              color: Colors.white,
                              fontSize: 28.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image 1
                              Row(
                                children: [
                                  Image.asset(
                                    'lib/images/icons/guess_button.png',
                                    height: 50.0,
                                    width: 50.0,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 20),
                                  const Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        'As you play, this \'Guess\' button will appear. Click on it when you\'re ready to type the name of the character you suspect. You only have 3 attempts to make the correct guess.',
                                        style: TextStyle(
                                          fontFamily: 'New Century Schoolbook',
                                          color: Colors.white,
                                          fontSize: 16.0,
                                        ),
                                        textAlign: TextAlign.justify,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              // Second set of image and text
                              const Row(
                                children: [
                                  // Image 2
                                  SizedBox(width:10),
                                  Icon(Icons.refresh, size: 38.0),
                                  SizedBox(width: 20),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        'Click on this \'Restart\' button to lose all progress in the game and to start from the beginning.',
                                        style: TextStyle(
                                          fontFamily: 'New Century Schoolbook',
                                          color: Colors.white,
                                          fontSize: 16.0,
                                        ),
                                        textAlign: TextAlign.justify,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20.0),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
