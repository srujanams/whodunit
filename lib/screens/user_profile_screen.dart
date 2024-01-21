import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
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
                center: Alignment(0, 0),
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.9),
                ],
                radius: 1.0,
              ),
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: MediaQuery.of(context).size.height / 2,
                pinned: true,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                flexibleSpace: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'lib/images/icons/detective_v2_3.png',
                      /*  fit: BoxFit.fitWidth,
                        height: 100,
                        width: 100,*/
                      ),
                    ),
                  ],
                ),
              ),
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              'BRIEFING',
                              style: TextStyle(
                                fontFamily: 'New Century Schoolbook',
                                fontSize: 28.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 20.0),
                          buildInstructionText(
                            'As the lead detective, investigate the mysterious murders on Soldier Island.',
                          ),
                          SizedBox(height: 20.0),
                          buildInstructionText(
                            'Engage in conversations with characters; remember, you have limited text messages before another murder unfolds.',
                          ),
                          SizedBox(height: 20.0),
                          buildInstructionText(
                            'Click on a character\'s name in the chat to explore their profile.',
                          ),
                          SizedBox(height: 20.0),
                          buildInstructionText(
                            ' Delve into the narrative through the story icon or decipher poetic clues with the poem icon.',
                          ),
                          SizedBox(height: 20.0),
                          buildInstructionText(
                            'While you can\'t chat with the deceased, their profiles reveal insights that may hold the key to solving the case.',
                          ),
                          SizedBox(height: 20.0),
                          buildInstructionText(
                            'Make the right guess within three attempts to crack the case. Good luck!',
                          ),
                          SizedBox(height: 40.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildInstructionText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'New Century Schoolbook',
        fontSize: 18.0,
        color: Colors.white,
      ),
      textAlign: TextAlign.justify,
    );
  }
}
