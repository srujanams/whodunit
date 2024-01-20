import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:whodunit/consts.dart';
import 'package:whodunit/screens/character_profiles/character_profile_screen.dart';
import 'package:whodunit/screens/models/character_model.dart';

class WilliamChat extends StatefulWidget {
 // const WilliamChat({super.key});
  final List<User> characters = User.users;

  @override
  State<WilliamChat> createState() => _WilliamChatState();
}

class _WilliamChatState extends State<WilliamChat> {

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
    firstName: 'William Henry',
    lastName: 'Blore',
  );


  List<ChatMessage> _messages = <ChatMessage>[];
  List<ChatUser> _typingUsers = <ChatUser>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white,),
          onPressed: () => Navigator.of(context).pop(),
        ),
        /*backgroundColor: Theme.of(context).colorScheme.inversePrimary,*/
        /*backgroundColor: Color(0x44000000),*/
        backgroundColor: Colors.black,
        /*backgroundColor: Colors.transparent,*/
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
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[7])));
                    },
                    child: Ink.image(
                      image: AssetImage("lib/images/character_portraits/WilliamHenryBlore.png"),
                      /*height: 100,
                                width: 100,*/
                      height: 40,
                      width: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Flexible(
                  child: Container(
                    margin: EdgeInsets.only(left: 10),
                    child: TextButton(
                      child: Text("William Blore",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontFamily: 'New Century Schoolbook',
                              letterSpacing: 1)),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[7])));
                      },
                    ),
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
                size: 30,
              ),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[7])));
              },
            ),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
          .collection('messages-william')
          .orderBy('createdAt', descending: true)
          .snapshots(),
        builder: (context, snapshot) {
          List? items = [];
          if(snapshot.hasData) {
            items = snapshot.data!.docs;
            for(int i = 0; i<items.length; i++){
              ChatMessage message = ChatMessage.fromJson(items[i].data());
              if(!_messages.contains(message)){
                _messages.add(message);
              }
            }
          }
          return Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("lib/images/backgrounds/background_V1.png"),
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
                  inputOptions: InputOptions(
                    inputToolbarStyle: BoxDecoration(
                      /*color: Colors.blue,*/
                    ),
                    /*sendButtonBuilder: yourSendButtonBuilder,*/
                  ),
                  currentUser: _currentUser,
                  typingUsers: _typingUsers,
                  messageOptions: MessageOptions(
                    currentUserContainerColor: Colors.black54,
                    containerColor: Colors.black26,
                    textColor: Colors.white,
                    showOtherUsersAvatar: false,
                    showOtherUsersName: false,
                    avatarBuilder: yourAvatarBuilder,
                  ),
                  onSend: (ChatMessage m) {
                    getChatResponse(m);
                    FirebaseFirestore.instance
                        .collection('messages-william')
                        .add(m.toJson());
                  }, messages: _messages),
            ),
          );
        }
      ),
    );
  }

  /*Widget yourSendButtonBuilder(Function send) {
    return Center(
        child: IconButton(
            icon: const Icon(
              Icons.send_rounded,
              color: Colors.white,
              size: 30,
            ),
          onPressed: () {},
        ),
    );
  }*/

  /*Widget Function(Function send) defaultSendButton({
    required Color color,
    IconData icon = Icons.send_rounded,
    EdgeInsets? padding,
}) =>
      (Function fct) => InkWell(
        onTap: () => fct(),
        child: Padding(
          padding: padding ??
          const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Icon(
            Icons.send_rounded,
            color: Colors.white,
          ),
        ),
      );*/

  Widget yourAvatarBuilder(ChatUser user, Function? onAvatarTap, Function? onAvatarLongPress) {
    return Center(
      child: Material(
        shape: CircleBorder(),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Image.asset(
          'lib/images/character_portraits/WilliamHenryBlore.png',
          height: 35,
          width: 35,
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
        return Messages(role: Role.user, content: m.text, name: "response_instructions");
      } else {
        return Messages(role: Role.assistant, content: m.text);
      }
    }).toList();
    final request = ChatCompleteText(
      /*model: GptTurbo0301ChatModel(),*/
      model: GptTurbo0631Model(),
      messages: _messagesHistory,
      maxToken: 200,
      functions: [
        FunctionData(
          name: "response_instructions",
          description: dynamicContextforAI(),
        ),
      ],
      functionCall: FunctionCall.auto,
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
          FirebaseFirestore.instance
              .collection('messages-william')
              .add(ChatMessage(
              user: _gptChatUser,
              createdAt: DateTime.now(),
              text: element.message!.content).toJson());
        });
      }
    }
    setState(() {
      _typingUsers.remove(_gptChatUser);
    });
  }

  String dynamicContextforAI() {
    String dynamicContext = "You are William Henry Blore. A character from the book 'And Then There Were None' by Agatha Christie. You need to answer the users questions as William Henry Blore. It is crucial that you stay on topic and never leave your role as William Henry Blore!";
    if (_messages.length > 2) {
      dynamicContext = "You are Emily Brent. A character from the book 'And Then There Were None' by Emily Brent. You need to answer the users questions as Emily Brent. It is crucial that you stay on topic and never leave your role as Emily Brent!";
    }
    return dynamicContext;
  }
}