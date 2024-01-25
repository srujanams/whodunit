import 'package:flutter/material.dart';
import 'package:whodunit/screens/living_room__home.dart';
import 'package:whodunit/screens/reveal_story_screen.dart';
class CongratulationsScreen extends StatefulWidget {
  @override
  _CongratulationsScreenState createState() => _CongratulationsScreenState();
}

class _CongratulationsScreenState extends State<CongratulationsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);

    // Start the animation when the screen is first displayed
    _animationController.forward();
  }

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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // to hide the back button
        actions: [],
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
              gradient: RadialGradient(
                center: const Alignment(0, 0),
                colors: [
                  Colors.black.withOpacity(1.0),
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.9),
                ],
                radius: 1.0,
              ),
          ),
          // Content with Fade-in Animation
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Center(
                    child: Text(
                      'Congratulations!',
                      style: TextStyle(
                        fontFamily: 'New Century Schoolbook',
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  const Text(
                    'You cracked the case.',
                    style: TextStyle(
                      fontFamily: 'New Century Schoolbook',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            RevealStoryPageRoute(builder: (context) => StoryScreen()),
                          );
                        },
                        /*style: ElevatedButton.styleFrom(
                          primary: Colors.white,
                          onPrimary: Colors.black,
                        ),*/
                        child: const Text(
                            'Reveal Story',
                            style: TextStyle(
                              fontFamily: 'New Century Schoolbook',
                              fontSize: 16.0,
                              color: Colors.white,
                            ),),
                      ),
                      const SizedBox(width: 20.0),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const LivingRoom(title: 'YourTitleHere')),
                                (route) => false, // This removes all routes from the stack, effectively resetting the navigation stack
                          );
                          Future.delayed(Duration.zero, () {
                            showPlayAgainSnackBar(context);
                          });
                          resetChats();
                        },
                        /*style: ElevatedButton.styleFrom(
                          primary: Colors.white,
                          onPrimary: Colors.black,
                        ),*/
                        child: const Text(
                            'Play Again',
                          style: TextStyle(
                            fontFamily: 'New Century Schoolbook',
                            fontSize: 16.0,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ),],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
