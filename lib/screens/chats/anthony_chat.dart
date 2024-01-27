import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:whodunit/consts.dart';
import 'package:whodunit/screens/character_profiles/character_profile_screen.dart';
import 'package:whodunit/screens/models/character_model.dart';

class AnthonyChat extends StatefulWidget {
  //const AnthonyChat({super.key});

  final List<User> characters = User.users;
  /*User findUserByName(String name) {
    return characters.firstWhere((user) => user.name == name);
  } */


  @override
  State<AnthonyChat> createState() => _AnthonyChatState();
}

class _AnthonyChatState extends State<AnthonyChat> {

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
      id: '1',
      firstName: 'Detective',
      lastName: 'Columbo',
  );

  final ChatUser _gptChatUser = ChatUser(
    id: '2',
    firstName: 'Anthony',
    lastName: 'Marston',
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


    InputOptions deadInput = InputOptions();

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

    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        scrolledUnderElevation: 0,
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
                      Navigator.of(context).push(MaterialPageRoute
                        (builder: (context) => CharScreen(user: widget.characters[0])));
                    },
                    child: Ink.image(
                      image: AssetImage("lib/images/character_portraits/AnthonyMarston_DEAD.png"),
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
                      child: Text("Anthony Marston",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontFamily: 'New Century Schoolbook',
                              letterSpacing: 1)),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[0])));
                      },
                    ),
                  ),),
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
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CharScreen(user: widget.characters[0])));
              },
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/images/backgrounds/background_V1_DEAD.png"),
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
              /*nputOptions: InputOptions(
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
                containerColor: Colors.black26,
                textColor: Colors.white,
                showOtherUsersAvatar: false,
                showOtherUsersName: false,
                avatarBuilder: yourAvatarBuilder,
              ),
              onSend: (ChatMessage m) {
                getChatResponse(m);
              }, messages: _messages),
        ),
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
          'lib/images/character_portraits/AnthonyMarston.png',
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
        });
      }
    }
    setState(() {
      _typingUsers.remove(_gptChatUser);
    });
  }

  String dynamicContextforAI() {
    String dynamicContext = "You are Anthony Marston. A character from the book 'And Then There Were None' by Agatha Christie. You need to answer the users questions as Anthony Marston. It is crucial that you stay on topic and never leave your role as Anthony Marston!";
    if (_messages.length > 2) {
      dynamicContext = "You are Vera Claythorne. A character from the book 'And Then There Were None' by Agatha Christie. You need to answer the users questions as Vera Claythorne. It is crucial that you stay on topic and never leave your role as Vera Claythorne!";
    }
    return dynamicContext;
  }
}