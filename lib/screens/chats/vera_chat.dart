import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:whodunit/consts.dart';
import 'package:whodunit/data_layer/database_service.dart';
import 'package:whodunit/screens/character_profiles/character_profile_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class VeraChat extends StatefulWidget {
  const VeraChat({super.key});

  @override
  State<VeraChat> createState() => _VeraChatState();
  }

  class _VeraChatState extends State<VeraChat> {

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
    firstName: 'Vera',
    lastName: 'Claythorne',
  );


  late List<ChatMessage> _messages = <ChatMessage>[];
  final List<ChatUser> _typingUsers = <ChatUser>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white,),
          onPressed: () => Navigator.of(context).pop(),
        ),
        /*backgroundColor: Theme.of(context).colorScheme.inversePrimary,*/
        backgroundColor: const Color(0x44000000),
        /*backgroundColor: Colors.transparent,*/
        /*title: Text("Character Chat", style: TextStyle(color: Colors.white),),*/
        title: Row(
          children: [
            Container(
              margin: const EdgeInsets.all(0),
              child: Material(
                color: Colors.black,
                elevation: 8,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAliasWithSaveLayer,
                child: InkWell(
                  splashColor: Colors.black26,
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const CharacterProfile()));
                  },
                  child: Ink.image(
                    image: const AssetImage("lib/images/character_portraits/VeraClaythorne.png"),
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
              margin: const EdgeInsets.only(left: 10),
              child: TextButton(
                child: const Text("Vera Claythorne",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: 'New Century Schoolbook',
                        letterSpacing: 1)),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => const CharacterProfile()));
                },
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.info_outline_rounded,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => const CharacterProfile()));
            },
          ),
        ],
      ),
      body:
      //I added here StreamBuilder to load messages saved in database
      //not sure if it is the right place to do that
      StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('messages-vera')
              .orderBy("createdAt", descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            List items = snapshot.data!.docs;
            /* //does not work for some reason
            _messages = items.map((i) => ChatMessage.fromJson(i.data)).toList();
             */
            for(int i = 0; i<items.length; i++){
              ChatMessage message = ChatMessage.fromJson(items[i].data());
              _messages.add(message);
            }
            /*
            if(_messages.isEmpty){
              return const Center(
                child: Text("Ask me a question"),
              );
            }
            else*/ {
              return Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("lib/images/backgrounds/background_V1.png"),
                    opacity: 1,
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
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
                  child: DashChat(
                      inputOptions: const InputOptions(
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
                            .collection('messages-vera')
                            .add(m.toJson());
                      }, messages: _messages),

                ),
              );
            }
          }
      ),
    );
  }

  Widget yourAvatarBuilder(ChatUser user, Function? onAvatarTap, Function? onAvatarLongPress) {
    return Center(
      child: Material(
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Image.asset(
          'lib/images/character_portraits/VeraClaythorne.png',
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
      maxToken: 100,
      functions: [
        FunctionData(
          name: "response_instructions",
          description: "You are Vera Claythorne. A character from the book 'And Then There Were None' by Agatha Christie. You need to answer the users questions as Vera Claythorne. It is crucial that you stay on topic and never leave your role as Vera Claythorne!",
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
              .collection('messages-vera')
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


}