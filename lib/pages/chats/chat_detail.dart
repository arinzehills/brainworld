import 'package:brainworld/components/no_items_widget.dart';
import 'package:brainworld/components/profile_user_widget.dart';
import 'package:brainworld/components/utilities_widgets/mydialogs.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/controllers/chat_controller.dart';
import 'package:brainworld/pages/chats/components/build_message_list.dart';
import 'package:brainworld/pages/chats/components/chat_icon_gradient.dart';
import 'package:brainworld/models/message.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart';

class ChatDetail extends StatefulWidget {
  final String sendersId;
  final String clickeduserid;
  final String? senderEmail;
  final String? clickedEmail;
  //this is  identifies the user that u click to view his chat
  final String? name;
  const ChatDetail(
      {Key? key,
      required this.clickeduserid,
      required this.sendersId,
      this.clickedEmail,
      this.senderEmail,
      this.name})
      : super(key: key);

  @override
  State<ChatDetail> createState() => _ChatDetailState();
}

class _ChatDetailState extends State<ChatDetail> {
  String groupChatId = '';
  final _controller = TextEditingController();
  ChatController chatController = ChatController();
  List<String> selectedChats = [];

  late Socket socket;
  @override
  void initState() {
    readLocal();
    socketServer();
    Future.delayed(Duration(microseconds: 2));

    socket.emit('sendMessage', {
      {'chatID': groupChatId, "data": null}
    });
    setupSocketListener();
    super.initState();
  }

  @override
  void dispose() {
    socket.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: selectedChats.length > 0 ? danger : Colors.white,
        flexibleSpace: SafeArea(
          child: Container(
            padding: EdgeInsets.only(right: 3, left: 3),
            child: selectedChats.length > 0
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Constants.topMargin(0),
                      GestureDetector(
                        onTap: () {
                          MyDialogs.generalDialog(context,
                              title: 'Confirm Delete',
                              message:
                                  "Are you sure you want to delete?\n\n NB: you can only delete your own message",
                              confirmLabel: 'Submit', confirmClick: () async {
                            deleteMessage();
                            Navigator.pop(context);
                          }).then((value) => {});
                        },
                        child: Icon(
                          IconlyBold.delete,
                          color: iconsColor,
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: <Widget>[
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Color.fromARGB(105, 237, 235, 235)),
                          child: Center(
                            child: Icon(
                              IconlyBold.arrow_left,
                              color: iconsColor,
                            ),
                          ),
                        ),
                      ),
                      ProfileUserWidget(
                          userId: widget.clickeduserid,
                          subTitle: 'Online now',
                          subTitleColor: Color(0xff18DE4E),
                          headerFontSize: 13,
                          // withGapBwText: true,
                          containerWidthRatio: 0.69,
                          skeltonWidth: 50),
                      GestureDetector(
                          onTap: () => showDialog(
                              context: context,
                              barrierColor: Colors.white54,
                              builder: (context) => NoItemsWidget(
                                    isComingSoon: true,
                                  )),
                          child: Icon(IconlyBold.call, color: iconsColor)),
                      SizedBox(
                        width: 15,
                      ),
                      GestureDetector(
                        onTap: () => showDialog(
                            barrierColor: Colors.white54,
                            context: context,
                            builder: (context) => NoItemsWidget(
                                  isComingSoon: true,
                                )),
                        child: Icon(
                          IconlyBold.video,
                          color: iconsColor,
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                    ],
                  ),
          ),
        ),
      ),
      body: Stack(children: [
        Consumer<ChatController>(builder: (_, provider, __) {
          return BuildMessageList(
            itemCount: provider.messages.length,
            onReturnSelectedChat: (messages) =>
                setState(() => selectedChats = messages),
            messages: provider.messages.reversed.toList(),
            sendersId: widget.sendersId,
          );
        }),
        Align(
          alignment: Alignment.bottomLeft,
          child: Container(
            padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
            height: 100,
            width: double.infinity,
            color: Color.fromARGB(255, 224, 230, 250),
            child: Row(
              children: <Widget>[
                ChatIconGradient(
                  pressed: () {
                    showDialog(
                        barrierColor: Colors.white54,
                        context: context,
                        builder: (context) => NoItemsWidget(
                              isComingSoon: true,
                            ));
                  },
                  iconName: Icons.add,
                  bgColor: myblueGradientTransparent,
                ),
                IconButton(
                  onPressed: () {
                    // Navigator.pop(context);
                    showDialog(
                        barrierColor: Colors.white54,
                        context: context,
                        builder: (context) => NoItemsWidget(
                              isComingSoon: true,
                            ));
                  },
                  icon: Icon(
                    IconlyBold.voice,
                    color: iconsColor,
                  ),
                ),
                SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textCapitalization: TextCapitalization.sentences,
                    autocorrect: true,
                    enableSuggestions: true,
                    decoration: InputDecoration(
                        fillColor: Colors.red,
                        hintText: "Write message...",
                        hintStyle: TextStyle(color: Color(0xffC9C4C4)),
                        border: InputBorder.none),
                  ),
                ),
                SizedBox(
                  width: 15,
                ),
                ChatIconGradient(
                    pressed: () {
                      if (_controller.text.trim().isNotEmpty) {
                        sendMessage();
                      }
                    },
                    iconName: IconlyBold.send,
                    iconSize: 30,
                    bgHeight: 60,
                    bgColor: myOrangeGradientTransparent),
                SizedBox(
                  width: 15,
                ),
              ],
            ),
          ),
        ),
      ]),
    );
  }

  void socketServer() {
    try {
      socket = io(socketUrl, <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': false,
        'forceNew': true
      });
      socket.connect();
      socket.on('connect', (data) => print('Connected:' + socket.id!));
    } catch (e) {
      print(e.toString());
    }
  }

  setupSocketListener() {
    socket.on('_getAllChats', (data) {
      var chats = data['chats'];
      for (var data in chats) {
        dynamic list = Provider.of<ChatController>(context, listen: false)
            .messages
            .where((chat) => chat.id == data['_id']);

        Future.delayed(Duration(microseconds: 2));
        if (list.length == 0) {
          Provider.of<ChatController>(context, listen: false)
              .addNewMessage(UsersMessage.fromJson(data));
        }
      }
    });
  }

  void readLocal() {
    String currentUserId = widget.sendersId;
    String peerId = widget.clickeduserid;
    if (currentUserId.compareTo(peerId) > 0) {
      groupChatId = '$currentUserId-$peerId';
    } else {
      groupChatId = '$peerId-$currentUserId';
    }
  }

  Future<void> sendMessage() async {
    // FocusScope.of(context).unfocus(); //this unfocusses the keybaord
    Map<String, dynamic>? messageJson = {
      "sendersId": widget.sendersId,
      "recieversId": widget.clickeduserid,
      // "sendersEmail": widget.senderEmail,
      // "recieversEmail": widget.clickedEmail,
      "messageText": _controller.text,
      "sentAt": DateTime.now().toString(),
    };
    socket.emit('sendMessage',
        {"data": messageJson, "chatID": groupChatId}); //sends data to back
    _controller.clear(); //clears the text in the text field
  }

  Future<void> deleteMessage() async {
    Map<String, dynamic>? messageJson = {
      "sendersId": widget.sendersId,
      "recieversId": widget.clickeduserid,
      "messageText": _controller.text,
    };
    socket.emit('sendMessage', {
      "data": messageJson,
      "chatID": groupChatId,
      "chatType": 'delete',
      'messages': selectedChats
    }); //sends data to back
    _controller.clear();
  }
}
