import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/message.dart';
import 'package:flutter/material.dart';

class BuildMessageList extends StatefulWidget {
  List<UsersMessage> messages;
  int itemCount;
  String sendersId;
  Function(List<String>) onReturnSelectedChat;
  BuildMessageList(
      {Key? key,
      required this.messages,
      required this.sendersId,
      required this.onReturnSelectedChat,
      required this.itemCount})
      : super(key: key);

  @override
  State<BuildMessageList> createState() => _BuildMessageListState();
}

class _BuildMessageListState extends State<BuildMessageList> {
  int _limit = 20;
  int _limitIncrement = 20;
  // Map<int, List> selectedChats = {};
  List<String> selectedChats = [];

  final ScrollController listScrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    listScrollController.addListener(_scrollListener);
  }

  _scrollListener() {
    if (listScrollController.offset >=
            listScrollController.position.maxScrollExtent &&
        !listScrollController.position.outOfRange &&
        _limit <= widget.messages.length) {
      setState(() {
        _limit += _limitIncrement;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    print(selectedChats);
    return Padding(
      padding: const EdgeInsets.only(bottom: 98.0),
      child: ListView.builder(
          itemCount: widget.itemCount,
          padding: EdgeInsets.only(top: 10, bottom: 10),
          physics: BouncingScrollPhysics(),
          shrinkWrap: true,
          controller: listScrollController,
          reverse: true,
          itemBuilder: (context, index) {
            return buildMessageContainer(index);
          }),
    );
  }

  addToSelectedMessages(messageId) {
    bool existingMessage = selectedChats.any((id) => id == messageId);
    if (existingMessage) {
      // If yes, remove it
      setState(() => selectedChats.removeWhere((id) => id == messageId));
      widget.onReturnSelectedChat(selectedChats);
    } else {
      // If not, add it
      setState(() => selectedChats.add(messageId));
      widget.onReturnSelectedChat(selectedChats);
    }
  }

  Widget buildMessageContainer(int index) {
    bool isUser = widget.messages[index].sendersId == widget.sendersId;
    UsersMessage message = widget.messages[index];
    return GestureDetector(
      // onTap: () => setState(() => {
      //       showTime[index] == true
      //           ? showTime[index] = false
      //           : showTime[index] = true
      //     }),
      onTap: () => addToSelectedMessages(message.id),
      onLongPress: () => {
        print
        // setState(() => {selectedChats[index] = [...selectedChats[index],selectedChats[index]]}),
      },
      child: Container(
          color: selectedChats.contains(message.id)
              ? Colors.blue.withOpacity(0.1)
              : Colors.transparent,
          margin: EdgeInsets.symmetric(vertical: 1),
          padding: EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 10),
          child: (isUser ? buildSender(message) : buildReciever(message))),
    );
  }

  Widget buildSender(UsersMessage message) => Align(
        alignment: Alignment.topRight,
        child: Container(
          padding: EdgeInsets.all(16).copyWith(bottom: 5),
          width: size(context).width * 0.72,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xff2255FF),
                    Color(0xff1477FF).withOpacity(0.9),
                  ]),
              color: Colors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message.isDeleted
                    ? "🚫 This message has been deleted"
                    : message.messageText,
                style: TextStyle(
                    fontSize: message.isDeleted ? 10 : 15,
                    color: Colors.white,
                    fontStyle: message.isDeleted
                        ? FontStyle.italic
                        : FontStyle.normal),
              ),
              Constants.topMargin(10),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  message.sentAt.toString(),
                  style: TextStyle(fontSize: 10, color: white),
                ),
              )
            ],
          ),
        ),
        // showTime[index] == true
        //     ? Text(widget.messages[index].sentAt.toString())
        //     : SizedBox(),
      );
  Widget buildReciever(UsersMessage message) => Align(
        alignment: Alignment.topLeft,
        child: Container(
          width: size(context).width * 0.72,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.grey.shade200,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message.isDeleted
                    ? "🚫 This message has been deleted"
                    : message.messageText,
                style: TextStyle(
                    fontSize: message.isDeleted ? 10 : 15,
                    color: Color(0xff9B9B9B),
                    fontStyle: message.isDeleted
                        ? FontStyle.italic
                        : FontStyle.normal),
              ),
              Constants.topMargin(10),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  message.sentAt.toString(),
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              )
            ],
          ),
        ),
      );
}
