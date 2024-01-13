import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:whodunit/data_layer/models/message_content.dart';

const String MESSAGES_COLLECTION_REF = "messages";

class DatabaseService {
  final _firestore = FirebaseFirestore.instance;
  
  late final CollectionReference _messagesRef;
  
  DatabaseService(){
    _messagesRef = _firestore.collection(MESSAGES_COLLECTION_REF).withConverter<MessageContent>(
        fromFirestore: (snapshots, _) => MessageContent.fromJson(
            snapshots.data()!,
        ),
        toFirestore: (messageContent, _) => messageContent.toJson());
  }

  Stream<QuerySnapshot> getMessages() {
    return _messagesRef.snapshots();
  }

  void addMessage(MessageContent messageContent) async {
    _messagesRef.add(messageContent);
  }
}