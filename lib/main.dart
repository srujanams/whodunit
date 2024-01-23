import 'package:after_layout/after_layout.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whodunit/screens/living_room__home.dart';
import 'package:whodunit/screens/story_intro.dart';
import 'package:whodunit/theme/theme_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/services.dart';


String uuid = "";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  //cached data
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );

  //resetChats();

  initializeCurrentMessagesCountOfAllChats();

  runApp(const Whodunit());
}

class Whodunit extends StatelessWidget {
  const Whodunit({super.key});

  @override
  Widget build(BuildContext context) {

    //hide status bar
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    return MaterialApp(
      title: 'Whodunit',
      //here you can comment out the darkTheme to see how it looks without it
      theme: darkTheme,
      home: Splash(),
    );
  }
}

class Splash extends StatefulWidget {
  @override
  SplashState createState() => SplashState();
}

class SplashState extends State<Splash> with AfterLayoutMixin<Splash> {

  late SharedPreferences preferences;

  @override
  void initState(){
    super.initState();
    saveKey();
    init();
  }
  Future saveKey() async {
    preferences.setString('id', createUuid());
  }

  Future init() async {
    preferences = await SharedPreferences.getInstance();
    String? uid = preferences.getString('id');
    if(uid==null) return;
    setState(() => uuid = uid);
  }

  Future checkFirstSeen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool seen = (prefs.getBool('seen') ?? false);

    if (seen) {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LivingRoom(title: 'Living Room')));
    } else {
      await prefs.setBool('seen', true);
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const StoryIntroduction()));
    }

  }

  @override
  void afterFirstLayout(BuildContext context) => checkFirstSeen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Loading...'),
      ),
    );
  }
}

createUuid() {
  const uuid = Uuid();
  //Create UUID version-4
  return uuid.v4();
}
