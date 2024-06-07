import 'dart:convert';

import 'package:brainworld/components/custom_sliver_delegate.dart';
import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/no_items_widget.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/skeleton.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/controllers/chat_controller.dart';
import 'package:brainworld/controllers/chat_users_controller.dart';
import 'package:brainworld/models/chat_users_model.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/chats/components/chat_list_widget.dart';
import 'package:brainworld/models/message.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart';

class Chat extends StatefulWidget {
  // Socket chatSocket;
  Chat({
    Key? key,
    // required this.chatSocket
  }) : super(key: key);
  Text buildText({title}) {
    return Text(
      title,
      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
    );
  }

  Widget buildNoChats(String text, Size size) => Center(
        child: Container(
            height: size.height * 0.31,
            width: size.width * 0.7,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(100)),
                boxShadow: [
                  BoxShadow(
                    color: myhomepageBlue.withOpacity(0.24),
                    // spreadRadius: 5,
                    blurRadius: 10,
                    offset: Offset(0, 5), // changes position of shadow
                  ),
                ],
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.white, Colors.white])),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(50)),
                    child: Image.asset(
                      "assets/images/dullbaby.png",
                      height: 110,
                    )),
                Text(
                  ' no chats yet',
                )
              ],
            )),
      );

  @override
  _ChatState createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  late Socket socket;

  ChatUsersController chatUsersListController = ChatUsersController();
  var user;
  bool loading = false;
  // List<User> users = [];
  @override
  void initState() {
    super.initState();
    getUserFromStorage();
    socketServer();
    // Future.delayed(Duration(microseconds: 2));
    getUsers();
  }

  getUserFromStorage() async {
    var userValue = await AuthService().getuserFromStorage();
    setState(() {
      user = userValue;
    });
  }

  @override
  void dispose() {
    // socket.disconnect();
    super.dispose();
  }

  void socketServer() {
    try {
      socket = io(
          socketUrl,
          OptionBuilder().setTransports(['websocket']) // for Flutter or Dart VM
              .build());
      socket.connect();
      socket.on('connect', (data) => print('Connected:' + socket.id!));
      socket.on('connect_error',
          (error) => print('Connnection Error:' + error.message.toString()));
      socket.on('error', (error) => print('Error:' + error.message.toString()));
    } catch (e) {
      print(e.toString());
    }
  }

  void getUsers() async {
    setState(() => loading = true);
    var id =
        await AuthService().getuserFromStorage().then((value) => value!.id);
    socket.emit('_getUsersChats', {'sendersId': id ?? 'arinzehill@gmail.com'});
    socket.on('_allUsersChats', (allUsersChats) {
      chatUsersListController.chatUsers.clear();
      for (var chats in allUsersChats) {
        var chtUser = ChatUsers.fromJson(chats);
        if (this.mounted) {
          setState(() {
            chatUsersListController.chatUsers.add(chtUser);
          });
        }
      }
      // socket.close();
    });
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    int empty = 0;

    return Scaffold(
      drawer: MyDrawer(),
      appBar: MyAppMenuBar(title: 'Chats'),
      body: SafeArea(
        child: Stack(children: [
          RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(Duration(seconds: 1));
              // getUsers();
            },
            child: CustomScrollView(shrinkWrap: true, slivers: <Widget>[
              SliverPersistentHeader(
                pinned: true,
                floating: true,
                delegate: CustomSliverDelegate(
                  expandedHeight: 129,
                  chatUsersListController: chatUsersListController,
                  alignment: Alignment(0.0, 0.9),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      widget.buildText(title: 'Messages'),
                      loading
                          ? ListView.builder(
                              itemCount: 5,
                              physics: ScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return buildSkeleton(context);
                              })
                          : Obx(
                              () => chatUsersListController.chatUsers.length < 1
                                  ? NoItemsWidget(
                                      message:
                                          "You have not started any conversation",
                                      showButton: false,
                                    )
                                  : ListView.builder(
                                      itemCount: chatUsersListController
                                          .chatUsers.length,
                                      shrinkWrap: true,
                                      padding: EdgeInsets.only(top: 16),
                                      physics: ScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        ChatUsers chtUser =
                                            chatUsersListController
                                                .chatUsers[index];
                                        return ChatListWidget(
                                          socket: socket,
                                          userid: user.id == chtUser.sendersId
                                              ? chtUser.recieversId!
                                              : chtUser
                                                  .sendersId!, //if the current user is the sender just
                                          clickedUserId: chtUser.recieversId!,
                                          name: '',
                                          messageText: chtUser.messageText,
                                          // imageUrl: imgUrl[index],
                                          time: chtUser.sentAt,
                                          // isMessageRead: (index == 0 || index == 3)
                                          //     ? true
                                          //     : false,
                                        );
                                      }),
                            ),
                    ],
                  ),
                ),
              ),
            ]),
          )
        ]),
      ),
    );
  }

  Wrap buildSkeleton(context) {
    return Wrap(children: [
      Skeleton(width: 70, height: 70),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Skeleton(
            width: size(context).width * 0.54,
          ),
          SizedBox(height: 5),
          Skeleton(
            width: size(context).width * 0.4,
          ),
          // Skeleton(width: 80, height: 12),
        ],
      ),
    ]);
  }
}
