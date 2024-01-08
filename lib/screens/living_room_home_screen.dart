import 'package:flutter/material.dart';
import 'char_profile_screens.dart';
import 'package:whod_charprofilescreens/models/character_model.dart';

class LivingRoomHomeScreen extends StatelessWidget {

  final List<User> characters = User.users;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Living Room'),
        backgroundColor: Colors.transparent, // Set app bar background color to transparent
        elevation: 0, // Remove app bar shadow
      ),
      extendBodyBehindAppBar: true, // Extend background behind app bar
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/backgrounds/LivingRoom_V2.png', // Add your background image path
            fit: BoxFit.cover,
          ),
          ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, index) => ListTile(
              title: Text(
                characters[index].name,
                style: TextStyle(
                  color: Colors.white, // Set text color to white
                ),
              ),
              onTap: () {
                // Navigate to the character profile screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CharScreen(user: characters[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
