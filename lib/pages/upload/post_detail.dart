import 'package:brainworld/components/comment_fieldbox.dart';
import 'package:brainworld/components/course_tile.dart';
import 'package:brainworld/components/profile_user_widget.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/models/posts_model.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:socket_io_client/socket_io_client.dart';

class PostDetail extends StatefulWidget {
  PostsModel post;
  Socket socket;
  PostDetail({Key? key, required this.post, required this.socket})
      : super(key: key);

  @override
  State<PostDetail> createState() => _PostDetailState();
}

class _PostDetailState extends State<PostDetail> {
  var user;
  @override
  void initState() {
    // TODO: implement initState
    getUserFromStorage();
    super.initState();
  }

  getUserFromStorage() async {
    var userValue = await AuthService().getuserFromStorage();
    setState(() {
      user = userValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            IconlyBold.arrow_left,
            color: myhomepageLightBlue,
          ),
        ),
        elevation: 0,
        title: Text(
          'Post',
          style: TextStyle(color: Colors.black),
        ),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                CoursesTile(
                  post: widget.post,
                  socket: widget.socket,
                  isCommentDetail: true,
                ),
                Container(
                  height: size(context).height * 0.3,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 1.0),
                    child: ListView.builder(
                        itemCount: widget.post.comments!.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          bool isUser = widget.post.comments![index]
                                  ['user_id'] ==
                              user.id;
                          return Align(
                              alignment: isUser
                                  ? Alignment.bottomRight
                                  : Alignment.bottomLeft,
                              child: commentBox(index, isUser));
                        }),
                  ),
                ),
                SizedBox(
                  height: 40,
                )
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: CommentFieldBox(
                isCommentDetail: true,
                post: widget.post,
                socket: widget.socket,
              ),
            )
          ],
        ),
      ),
    );
  }

  commentBox(index, isUser) {
    return Container(
        // height: 70,
        constraints: BoxConstraints(
          minHeight: isUser ? 70 : 0,
        ),
        width: isUser ? null : size(context).width * 0.6,
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: !isUser ? Colors.grey.shade200 : null,
          gradient: !isUser
              ? null
              : LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                      Color(0xff2255FF),
                      Color(0xff1477FF).withOpacity(0.9),
                    ]),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            isUser
                ? SizedBox()
                : ProfileUserWidget(
                    userId: widget.post.comments![index]['user_id'],
                    isUtilityType: true,
                  ),
            Text(
              widget.post.comments![index]['comment'],
              style: TextStyle(
                  fontSize: 18, color: !isUser ? Colors.black : Colors.white),
            ),
          ],
        ));
  }
}
