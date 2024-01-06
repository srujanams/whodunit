import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class CharacterChat extends StatefulWidget {
  const CharacterChat({super.key});

  @override
  State<CharacterChat> createState() => _CharacterChatState();
}

class _CharacterChatState extends State<CharacterChat> {

  final ChatUser _currentUser = ChatUser(id: '1', firstName: 'Yuliya', lastName: 'Litvin');

  final ChatUser _gptChatUser = ChatUser(id: '2', firstName: 'Justice', lastName: 'Wargrave');


  List<ChatMessage> _messages = <ChatMessage>[];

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
        backgroundColor: Color(0x44000000),
        /*backgroundColor: Colors.transparent,*/
        title: Text("Character Chat", style: TextStyle(color: Colors.white),),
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
              messageOptions: const MessageOptions(
                currentUserContainerColor: Colors.black54,
                containerColor: Colors.black12,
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
    });
  }
}