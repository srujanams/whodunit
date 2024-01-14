import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:whodunit/consts.dart';
import 'package:whodunit/data_layer/database_service.dart';
import 'package:whodunit/screens/character_profiles/character_profile_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

//This screen was used for testing out the communication with firebase
//can maybe be used as main chat screen later

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {

  @override
  void initState(){
    super.initState();
  }

  final DatabaseService _databaseService = DatabaseService();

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


  final List<ChatMessage> _messages = <ChatMessage>[];
  final List<ChatUser> _typingUsers = <ChatUser>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Vera Claytorne"),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('messages').snapshots(),
        builder: (context, snapshot) {
        List items = snapshot.data!.docs;
        for(int i = 0; i<items.length; i++){
          ChatMessage message = ChatMessage.fromJson(items[i].data());
          _messages.add(message);
        }
        if(_messages.isEmpty){
              return const Center(
              child: Text("Ask me a question"),
              );
            }
            return DashChat(
              currentUser: _currentUser,
              onSend: (ChatMessage m){

              },
              messages: _messages,
            );
          }

      )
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
          description: "You are Vera Claythorne. You like apples. You need to answer the users questions as Vera Claythorne.",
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
              .collection('messages')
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