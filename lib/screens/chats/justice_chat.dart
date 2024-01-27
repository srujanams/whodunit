import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:whodunit/consts.dart';
import 'package:whodunit/main.dart';
import 'package:whodunit/screens/character_profiles/character_profile_screen.dart';
import 'package:whodunit/screens/models/character_model.dart';
import 'package:whodunit/context_manager.dart';
import 'package:whodunit/currentDeath_popup.dart';

class JusticeChat extends StatefulWidget {
//  const JusticeChat({super.key});
  final List<User> characters = User.users;

  @override
  State<JusticeChat> createState() => _JusticeChatState();
}

class _JusticeChatState extends State<JusticeChat> {

  final _openAI = OpenAI.instance.build(
    token: OPENAI_API_KEY,
    baseOption: HttpSetup(
      receiveTimeout: const Duration(
        seconds: 10,
      ),
    ),
    enableLog: true,
  );


  final ChatUser _currentUser = ChatUser(
      id: uuid,
      firstName: 'Detective',
      lastName: 'Columbo',
  );

  final ChatUser _gptChatUser = ChatUser(
    id: '2',
    firstName: 'Justice',
    lastName: 'Wargrave',
    /*profileImage: AssetImage("images/character_portraits/JudgeJusticeWargrave.png").toString(),*/
  );


  List<ChatMessage> _messages = <ChatMessage>[];
  List<ChatUser> _typingUsers = <ChatUser>[];


  @override
  Widget build(BuildContext context) {

    Widget deadSendButtonBuilder(Function send) {
      return Center(
        child: IconButton(
          icon: const Icon(
            Icons.near_me_disabled_sharp,
            color: Colors.grey,
            size: 30,
          ),
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            splashFactory: NoSplash.splashFactory,
          ),
        ),
      );
    }



    // Change Background Image
    String backgroundImage = "lib/images/backgrounds/background_V1.png";

    if (justiceDead == true) {
      backgroundImage = "lib/images/backgrounds/background_V1_DEAD.png";
    }


    InputOptions deadInput = InputOptions();

    if (justiceDead == true) {
      deadInput = InputOptions(
        sendButtonBuilder: deadSendButtonBuilder,
        inputDisabled: true,
        textController: TextEditingController(
          text: "No more chatting with this character.",
        ),
        inputTextStyle: TextStyle(
          color: Colors.black38,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      );
    } else {
	    deadInput = InputOptions(
		    sendButtonBuilder: defaultSendButton(
		        color: Colors.white,
		        icon: Icons.send,
		        padding: const EdgeInsets.symmetric(
		            horizontal: 8, vertical: 10),
			 ),
			 inputTextStyle: const TextStyle(
			     color: Colors.black87,
			 ),
			 cursorStyle: const CursorStyle(
			     color: Colors.black87,
			 ),
	    );
    }

    // Justice
    String justiceImage = "lib/images/character_portraits/JudgeJusticeWargrave.png";

    if (justiceDead == true) {
      justiceImage = "lib/images/character_portraits/JudgeJusticeWargrave_DEAD.png";
    }

    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white,),
          onPressed: () => Navigator.of(context).pop(thomasDead || emilyDead || justiceDead || philipDead || veraDead || williamDead || edwardDead),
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
                      int deadIndex = 5;
                      if (justiceDead == true) {
                        deadIndex = 12;
                      }
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[deadIndex])));
                    },
                    child: Ink.image(
                      image: AssetImage(justiceImage),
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
                      child: Text("Justice Wargrave",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontFamily: 'New Century Schoolbook',
                              letterSpacing: 1)),
                      onPressed: () {
                        int deadIndex = 5;
                        if (justiceDead == true) {
                          deadIndex = 12;
                        }
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[deadIndex])));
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
                int deadIndex = 5;
                if (justiceDead == true) {
                  deadIndex = 12;
                }
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[deadIndex])));
              },
            ),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('$uuid-messages-justice')
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          List? items = [];
          if(snapshot.hasData) {

            _messages.clear(); //list that is being displayed is being deleted

            //a completely new list is build
            items = snapshot.data!.docs;
            for(int i = 0; i<items.length; i++){
              ChatMessage message = ChatMessage.fromJson(items[i].data());
              _messages.add(message);
            }
          }

          return Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(backgroundImage),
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
                  /*inputOptions: InputOptions(
                    textController: TextEditingController(
                      text: "Ask a wise question...",
                    ),
                    inputTextStyle: TextStyle(
                      color: Colors.green,
                    ),
                    inputToolbarStyle: BoxDecoration(
                      /*color: Colors.blue,*/
                    ),
                    /*sendButtonBuilder: yourSendButtonBuilder,*/
                  ),*/
                  inputOptions: deadInput,
                  currentUser: _currentUser,
                  typingUsers: _typingUsers,
                  messageOptions: MessageOptions(
                    currentUserContainerColor: Colors.black54,
                    currentUserTextColor: Colors.white,
                    containerColor: Colors.black26,
                    textColor: Colors.white,
                    showOtherUsersAvatar: false,
                    showOtherUsersName: false,
                    avatarBuilder: yourAvatarBuilder,
                  ),
                  onSend: (ChatMessage m) {
                    setCurrentContext(false);
                    if (justiceDead == false) {
                      getChatResponse(m);
                    } else {
                      setState(() {});
                    }
                    FirebaseFirestore.instance
                        .collection('$uuid-messages-justice')
                        .add(m.toJson());
                    if (currentDeath_popUp != "") {
                      showCurrentDeathOverlay(context, currentDeath_popUp);
                      currentDeath_popUp = "";
                    }
                  },
                  messages: _messages
              ),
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
          'lib/images/character_portraits/JudgeJusticeWargrave.png',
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
          description: getContext(),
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
              .collection('$uuid-messages-justice')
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

  String getContext() {
    String context = "I want you to act like Justice Wargrave from the book called 'And Then There Were None' by Agatha Christie. I want you to respond and answer like Justice Wargrave, using the tone, manner and vocabulary Justice Wargrave would use. Do not write explanations. Only answer like Justice Wargrave. You must know all of the knowledge of Justice Wargrave.";
    context += getCurrentContext();
    return context;
  }

}