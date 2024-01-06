import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:whodunit/consts.dart';
import 'package:whodunit/application_layer/screens/character_profile_screen.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class CharacterChat extends StatefulWidget {
  const CharacterChat({super.key});

  @override
  State<CharacterChat> createState() => _CharacterChatState();
}

class _CharacterChatState extends State<CharacterChat> {

  final _openAI = OpenAI.instance.build(
    token: OPENAI_API_KEY,
    baseOption: HttpSetup(
      receiveTimeout: const Duration(
        seconds: 5,
      ),
    ),
    enableLog: true,
  );


  final ChatUser _currentUser = ChatUser(
      id: '1',
      firstName: 'Yuliya',
      lastName: 'Litvin');

  final ChatUser _gptChatUser = ChatUser(
      id: '2',
      firstName: 'Justice',
      lastName: 'Wargrave',
      profileImage: 'whodunit/images/character_portraits/JudgeJusticeWargrave.png');


  List<ChatMessage> _messages = <ChatMessage>[];
  List<ChatUser> _typingUsers = <ChatUser>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        /*leading: Container(
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back_ios, color: Colors.white,),
                onPressed: () => Navigator.of(context).pop(),
              ),
              Container(
                margin: EdgeInsets.only(right: 0),
                child: Material(
                  color: Colors.black,
                  elevation: 8,
                  shape: CircleBorder(),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: InkWell(
                    splashColor: Colors.black26,
                    onTap: () {
                      /*Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));*/
                    },
                    child: Ink.image(
                      image: AssetImage("images/character_portraits/JudgeJusticeWargrave.png"),
                      /*height: 100,
                                width: 100,*/
                      height: 30,
                      width: 30,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),*/
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white,),
          onPressed: () => Navigator.of(context).pop(),
        ),
        /*backgroundColor: Theme.of(context).colorScheme.inversePrimary,*/
        backgroundColor: Color(0x44000000),
        /*backgroundColor: Colors.transparent,*/
        /*actions: [
          IconButton(
              onPressed: () {},
              icon: Image.asset('images/character_portraits/JudgeJusticeWargrave.png'),),
        ],*/
        /*title: Text("Character Chat", style: TextStyle(color: Colors.white),),*/
        title: Container(
          child: Row(
            children: [
              Container(
                margin: EdgeInsets.all(0),
                child: Material(
                  color: Colors.black,
                  elevation: 8,
                  shape: CircleBorder(),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: InkWell(
                    splashColor: Colors.black26,
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));
                    },
                    child: Ink.image(
                      image: AssetImage("images/character_portraits/JudgeJusticeWargrave.png"),
                      /*height: 100,
                                width: 100,*/
                      height: 40,
                      width: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 10),
                child: TextButton(
                    child: Text("Justice Wargrave",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontFamily: 'New Century Schoolbook',
                            letterSpacing: 1)),
                onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));
                      },
                ),
              ),
            ],
          ),
        ),
        actions: [
          Container(
            /*margin: EdgeInsets.only(left: 60),*/
            child: IconButton(
              icon: const Icon(
                Icons.info_outline_rounded,
                color: Colors.white,
                size: 30,),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharacterProfile()));
              },
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/backgrounds/background_V1.png"),
            opacity: 1,
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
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
          child: DashChat(
              currentUser: _currentUser,
              typingUsers: _typingUsers,
              messageOptions: const MessageOptions(
                currentUserContainerColor: Colors.black54,
                containerColor: Colors.black26,
                textColor: Colors.white,
              ),
              onSend: (ChatMessage m) {
                getChatResponse(m);
              }, messages: _messages),
        ),
      ),
    );
  }

  Future<void> getChatResponse(ChatMessage m) async {
    setState(() {
      _messages.insert(0, m);
      _typingUsers.add(_gptChatUser);
    });
    List<Messages> _messagesHistory = _messages.reversed.map((m) {
      if (m.user == _currentUser) {
        return Messages(role: Role.user, content: m.text);
      } else {
        return Messages(role: Role.assistant, content: m.text);
      }
    }).toList();
    final request = ChatCompleteText(
        model: GptTurbo0301ChatModel(),
        messages: _messagesHistory,
        maxToken: 200,
    );
    final response = await _openAI.onChatCompletion(request: request);
    for (var element in response!.choices) {
      if (element.message != null) {
        setState(() {
          _messages.insert(
              0, ChatMessage(
              user: _gptChatUser,
              createdAt: DateTime.now(),
              text: element.message!.content),
          );
        });
      }
    }
    setState(() {
      _typingUsers.remove(_gptChatUser);
    });
  }
}