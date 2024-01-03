import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'application_layer/screens/chat_screen.dart';
import 'application_layer/screens/home_screen.dart';
import 'data_layer/config.dart';

Future<void> main() async {
  /*final client = StreamChatClient(
    Config.apiKey,
    logLevel: Level.INFO,
  );

  await client.connectUser(
    User(
      id: 'detective',
      extraData: {
        "name": "Detective",
        "image": "https://fastly.picsum.photos/id/372/200/200.jpg?hmac=QFGGlcWGNWBK0oDD1jghIaCvGIFU5iJJcd2VhF5oH6o",
      },
    ),
    Config.userToken,
  );

  final channel = client.channel(
    'messaging',
    id: 'murdermystery',
    extraData: {
      "name": "Murder Mystery",
      "image": "https://fastly.picsum.photos/id/372/200/200.jpg?hmac=QFGGlcWGNWBK0oDD1jghIaCvGIFU5iJJcd2VhF5oH6o",
    },
  );

  channel.watch();*/

  /*runApp(MyChat(client, channel));*/
  runApp(const WhodunitHome());
}
