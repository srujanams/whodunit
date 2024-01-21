import 'package:flutter/material.dart';
import 'package:whodunit/screens/living_room__home.dart';
import 'package:whodunit/theme/theme_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // cached data
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );
  runApp(const Whodunit());
}

class Whodunit extends StatelessWidget {
  const Whodunit({super.key});

  @override
  Widget build(BuildContext context) {
    // Hide the status bar
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    return MaterialApp(
      title: 'Whodunit',
      // Here you can comment out the darkTheme to see how it looks without it
      theme: darkTheme,
      home: const LivingRoom(title: 'Living Room'),
    );
  }
}
