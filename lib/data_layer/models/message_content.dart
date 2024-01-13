import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';

class MessageContent {
  final ChatUser user;
  final DateTime createdAt;
  final String content;

  MessageContent({
    required this.user,
    required this.content,
    required this.createdAt,
  });

  MessageContent.fromJson(Map<String, Object?> json)
      : this(
          user: json['user']! as ChatUser,
          content: json['content']! as String,
          createdAt: json['createdAt']! as DateTime,
        );

  Map<String, Object?> toJson() {
    return {
      'user': user,
      'content': content,
      'createdAt': createdAt,
    };
  }
}