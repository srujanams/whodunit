import 'package:flutter/material.dart';
import 'package:whod_charprofilescreens/models/character_model.dart';

class CharScreen extends StatelessWidget {
  const CharScreen({Key? key, required this.user}) : super(key: key);

  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/backgrounds/background_V2.png',
            fit: BoxFit.cover,
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height / 2,
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Image.asset(user.imageUrl),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${user.name}',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'C059', // Change to your preferred serif font
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Status: ${user.status}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          fontFamily: 'Georgia', // Change to your preferred serif font
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 15),
                      if (user.status == 'Dead') ...[
                        _buildSection('Manner of Death', '${user.mannerOfDeath}'),
                        SizedBox(height: 15),
                      ],
                      //SizedBox(height: 15),
                      _buildSection('Background', '${user.background}'),
                      SizedBox(height: 15),
                      _buildSection('Accusation', '${user.accusation}'),
                      SizedBox(height: 15),
                      _buildSection('The Invitation', '${user.reason}'),
                      SizedBox(height: 15),
                      _buildSection('Personality', ''),
                      SizedBox(height: 5),
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        children: user.personality
                            .map((interest) => Container(
                          padding: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white),
                          ),
                          child: Text(
                            interest,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Georgia', // Change to your preferred serif font
                              color: Colors.white,
                            ),
                          ),
                        ))
                            .toList(),
                      ),
                      SizedBox(height: 15),
                      if (user.status == 'Dead') ...[
                        _buildSection('Poem', '"${user.poem}"'),
                      ],
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String heading, String text) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          fontFamily: 'Georgia', // Change to your preferred serif font
          color: Colors.white,
        ),
        children: [
          TextSpan(text: '$heading: '),
          TextSpan(
            text: text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              fontFamily: 'Georgia', // Change to your preferred serif font
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
