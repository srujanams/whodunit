import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class MyChat extends StatelessWidget {
  final StreamChatClient client;
  final Channel channel;

  MyChat(this.client, this.channel);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData.dark();
    return MaterialApp(
        builder: (context, widget) {
          return StreamChat(
            client: client,
            child: widget,
          );
        },
        home: StreamChannel(
          channel: channel,
          child: ChatScreen(),
        )
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: StreamChannelHeader(
        showBackButton: false,
        centerTitle: true,
      ),
      body: Column(children: [
        Expanded(child: StreamMessageListView(),
        ),
        StreamMessageInput(),
      ],),
    );
  }
}



