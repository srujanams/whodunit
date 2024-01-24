import 'package:flutter/material.dart';
import 'package:whodunit/screens/living_room__home.dart';

class GameOverScreen extends StatelessWidget {

  // Show a SnackBar to indicate that the game is restarted
  void showPlayAgainSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('The game is reset. You can now play again! :)'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // Make the app bar transparent
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0, // Remove app bar shadow
        actions: [], // Remove back button
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            'lib/images/backgrounds/LivingRoom_V2.png', // Replace with your image asset
            fit: BoxFit.cover,
          ),
          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),
          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Game Over',
                  style: TextStyle(
                    fontFamily: 'New Century Schoolbook',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Handle "Reveal Story" button logic
                      },
                      child: Text('Reveal Story'),
                    ),
                    SizedBox(width: 20.0),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => LivingRoom(title: 'YourTitleHere')),
                              (route) => false, // This removes all routes from the stack, effectively resetting the navigation stack
                        );
                        Future.delayed(Duration.zero, (){
                          showPlayAgainSnackBar(context);
                        });
                        resetChats();
                      },
                      child: Text('Play Again'),
                ),
                ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
