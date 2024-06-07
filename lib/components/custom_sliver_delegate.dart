import 'dart:async';
import 'dart:math';

import 'package:brainworld/components/profile_user_image.dart';
import 'package:brainworld/components/profile_user_widget.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/skeleton.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/controllers/chat_controller.dart';
import 'package:brainworld/controllers/chat_users_controller.dart';
import 'package:brainworld/models/chat_users_model.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/chats/chat.dart';
import 'package:brainworld/pages/chats/chat_detail.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/chats_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';

class CustomSliverDelegate extends SliverPersistentHeaderDelegate {
  final double expandedHeight;
  final bool hideTitleWhenExpanded;
  Widget?
      aligncontainerwidget; //the widget that is align/stacked at the top of the curve container
  ChatUsersController? chatUsersListController;

  String? searchHint;
  String? searchString;
  bool? showSearchButton;
  Function(String)? onTap; //this is for the horizontal categories widget
  Function(String)? onChanged; //this is for the search text field
  Alignment alignment;
  CustomSliverDelegate(
      {required this.expandedHeight,
      this.hideTitleWhenExpanded = true,
      this.aligncontainerwidget,
      this.searchHint,
      this.searchString,
      this.onChanged,
      this.chatUsersListController,
      this.showSearchButton,
      required this.alignment,
      this.onTap});

  List<String> imgUrl = [
    "assets/images/glory.png",
    "assets/images/GUC.jpeg",
    "assets/images/glory.png",
    "assets/images/manwithpc.png",
    "assets/images/manwithpc.png",
  ];
  var userHere;
  getRecentChats() async {
    return await ChatService.getUserRecentChats();
  }

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final appBarSize = expandedHeight - shrinkOffset;
    final cardTopPosition = expandedHeight / 2 - shrinkOffset;
    final proportion = 2 - (expandedHeight / appBarSize);
    final percent = proportion < 0 || proportion > 1 ? 0.0 : proportion;

    Size size = MediaQuery.of(context).size;
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      // Timer.periodic(Duration(seconds: 15), (timer) {
      //   setState(() {});
      // });

      return Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: textField(),
          ),
          Align(
            alignment: Alignment(1.0, 0.9),
            child: Opacity(
              opacity: percent,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 15,
                  top: 80,
                  right: 1,
                ),
                child: chatUsersListController!.chatUsers.length < 1
                    ? SizedBox()
                    : Wrap(
                        children: [
                          Chat().buildText(title: 'Quick Chat'),
                          FutureBuilder(
                              future: AuthService().getuserFromStorage(),
                              builder: (context, snapshot) {
                                if (!snapshot.hasData) {
                                  return SizedBox(height: 50, child: Loading());
                                }
                                var user = snapshot.data;

                                return Container(
                                    height: 90,
                                    width: double.infinity,
                                    child: Obx(
                                      () => ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: chatUsersListController!
                                              .chatUsers
                                              .sublist(
                                                  0,
                                                  min(
                                                      chatUsersListController!
                                                          .chatUsers.length,
                                                      5))
                                              .length,
                                          // shrinkWrap: true,
                                          //  padding: EdgeInsets.only(top: 10,bottom: 10),
                                          // physics: NeverScrollableScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            ChatUsers chtUser =
                                                chatUsersListController!
                                                    .chatUsers[index];

                                            return GestureDetector(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          ChangeNotifierProvider(
                                                        create: (context) =>
                                                            ChatController(),
                                                        child: ChatDetail(
                                                          sendersId: user.id,
                                                          clickeduserid: chtUser
                                                              .sendersId!,
                                                        ),
                                                      ),
                                                    ));
                                              },
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 10,
                                                          right: 10,
                                                          bottom: 10),
                                                  child: Container(
                                                      height: 0,
                                                      width: size.width * 0.22,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          19)),
                                                          color: Colors.white,
                                                          boxShadow: [
                                                            BoxShadow(
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.1),
                                                                blurRadius: 30,
                                                                spreadRadius: 0,
                                                                offset: Offset(
                                                                    5, 20))
                                                          ]),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        child: ProfileUserImage(
                                                            userId: user!.id ==
                                                                    chtUser
                                                                        .sendersId
                                                                ? chtUser
                                                                    .recieversId!
                                                                : chtUser
                                                                    .sendersId!),
                                                      ))),
                                            );
                                          }),
                                    ));
                              }),
                        ],
                      ),
              ),
            ),
          ),
        ],
      );
    });
  }

  @override
  double get maxExtent => expandedHeight + expandedHeight / 2;

  @override
  double get minExtent =>
      expandedHeight < 150 ? expandedHeight - 8 : expandedHeight - 100;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }

  Container textField() {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              offset: const Offset(
                5.0,
                5.0,
              ),
              blurRadius: 50.0,
              spreadRadius: 2.0,
            ),
          ]),
      child: TextFormField(
        decoration: InputDecoration(
            hintText: 'Search here...',
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(
                width: 0,
                style: BorderStyle.none,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: myhomepageBlue, width: 0.0),
              borderRadius: BorderRadius.circular(10.0),
            ),
            prefixIcon: Icon(
              IconlyBold.search,
              color: iconsColor,
            )),
      ),
    );
  }
}
