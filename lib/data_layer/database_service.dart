import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';

const String MESSAGES_COLLECTION_REF = "messages";

class DatabaseService {
  final _firestore = FirebaseFirestore.instance;
  
  late final CollectionReference _messagesRef;
  
  DatabaseService(){
    _messagesRef = _firestore.collection(MESSAGES_COLLECTION_REF).withConverter<ChatMessage>(
        fromFirestore: (snapshots, _) => ChatMessage.fromJson(
            snapshots.data()!,
        ),
        toFirestore: (chatMessage, _) => chatMessage.toJson());
  }

  Stream<QuerySnapshot> getMessages() {
    return _messagesRef.snapshots();
  }

  void addMessage(ChatMessage chatMessage) async {
    _messagesRef.add(ChatMessage);
  }
}