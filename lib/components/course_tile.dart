import 'dart:math';

import 'package:brainworld/components/bottomnavcomponents/bottomnavcomponents.dart';
import 'package:brainworld/components/comment_fieldbox.dart';
import 'package:brainworld/components/my_cachednetwork_image.dart';
import 'package:brainworld/components/profile_user_widget.dart';
import 'package:brainworld/components/utilities_widgets/mybottommodals.dart';
import 'package:brainworld/components/utilities_widgets/mydialogs.dart';
import 'package:brainworld/components/utilities_widgets/skeleton.dart';
import 'package:brainworld/components/utilities_widgets/url_to_readable.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/controllers/post_controller.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/chats/components/chat_icon_gradient.dart';
import 'package:brainworld/models/posts_model.dart';
import 'package:brainworld/pages/homepage/components/reactionicon.dart';
import 'package:brainworld/pages/upload/course/model/course.dart';
import 'package:brainworld/pages/upload/post_detail.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/bookmark_service.dart';
import 'package:brainworld/services/cart_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart';

class CoursesTile extends StatefulWidget {
  PostsModel post;
  String? commenttoShow;
  Socket socket;
  PostsController? postsController;
  int? courseIndex;

  bool isCommentDetail;
  CoursesTile(
      {Key? key,
      required this.post,
      required this.socket,
      this.postsController,
      this.commenttoShow,
      this.courseIndex,
      this.isCommentDetail = false})
      : super(key: key);

  @override
  State<CoursesTile> createState() => _CoursesTileState();
}

class _CoursesTileState extends State<CoursesTile> {
  var user;
  final _controller = TextEditingController();
  final cartController = Get.put(CartService());

  String comment = '';

  bool showCommentBox = false;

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
    int commentlength = widget.post.comments!.length;

    return user == null
        ? loadingSkeleton()
        : Container(
            padding: EdgeInsets.only(right: 5, left: 5),
            margin: EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ProfileUserWidget(
                          userId: widget.post.user_id!,
                          // comment: 'Brain World',
                          containerWidthRatio: 0.79,
                          // imageUrl: widget.post.imageUrl,
                          imageHeight: 60,
                          imageWidth: 60,
                          subTitle: widget.post.postedOn,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        ReactionIcon(
                            onClick: () {},
                            iconUrl: widget.post.postType == 'course'
                                ? 'assets/svg/gragicon.svg'
                                : 'assets/svg/posticon.svg'),
                        GestureDetector(
                            onTap: () async {
                              var ownerId = await AuthService()
                                  .getuserFromStorage()
                                  .then((value) => value!.id);
                              PostsModel course = widget.postsController!
                                  .allPost[widget.courseIndex!];
                              bool isOwner = ownerId == course.user_id;
                              if (course.postType == 'post' && !isOwner) {
                                Constants.showTaost(msg: "No a course");
                                return;
                              }
                              //  return                           widget.post.postType == 'course'
                              //                                 ?
                              // Constants.showTaost(msg: "")
                              courseDetailsBottomSheet(
                                  context: context,
                                  socket: widget.socket,
                                  course: course,
                                  cartController: cartController);
                            },
                            child: Icon(
                              Icons.more_vert_sharp,
                              size: 25,
                              color: Color.fromARGB(255, 45, 45, 45),
                            )),
                      ],
                    ),
                  ],
                ),
                widget.post.imageUrl != null
                    ? Center(
                        child: MyCachedNetworkImage(
                          imgUrl: widget.post.imageUrl!,
                          height: 130,
                        ),
                      )
                    : widget.post.postType == 'course'
                        ? MyCachedNetworkImage(
                            imgUrl: UrlToReadable.urlToReadableURL(
                                widget.post.videoURL!, '.png'),
                            width: size(context).width * 0.89,
                          )
                        : Image.asset(
                            'assets/images/womanwithlaptop.jpeg',
                            height: 120,
                            width: 600,
                          ),
                Container(
                  height: 20,
                  child: Text(
                    widget.post.title!.toUpperCase(),
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(
                  height: 32,
                  width: size(context).width * 0.96,
                  child: Text(
                    widget.post.caption ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: textGreyColor, fontSize: 13),
                  ),
                ),
                reactionRow(user!, commentlength),
                widget.isCommentDetail
                    ? (showCommentBox ? SizedBox() : SizedBox())
                    : showCommentBox
                        ? commentBox(commentlength)
                        : SizedBox()
              ],
            ),
          );
  }

  commentBox(int commentlength) {
    return Container(
      padding: EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          commentlength != 0
              ? TextButton(
                  style: TextButton.styleFrom(
                    textStyle: TextStyle(fontSize: 17),
                  ),
                  onPressed: null,
                  child: Text(
                    'View all ${commentlength} comments',
                    style: TextStyle(color: myhomepageBlue),
                  ),
                )
              : SizedBox(),
          commentlength == 0
              ? Center(
                  child: Text('No Comment for this post'),
                )
              : ProfileUserWidget(
                  userId: widget.post.comments!.last['user_id'],
                  isUtilityType: true,
                  subTitle: widget.post.comments!.last['comment'],
                  // comment: widget.post.comments!.last['comment'],
                ),
          // Text(commentlength != 0 ? widget.post.comments!.last['comment'] : ''),
          CommentFieldBox(post: widget.post, socket: widget.socket)
        ],
      ),
    );
  }

  Container reactionRow(User user, int commentlength) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16)),
          gradient: LinearGradient(colors: [
            Color.fromARGB(35, 34, 86, 255),
            Color.fromARGB(65, 20, 118, 255)
          ], begin: Alignment.topCenter)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ReactionIcon(
                iconUrl: 'assets/svg/loveicon.svg',
                onClick: () async {
                  likePost(widget.post.post_id, user.id);
                },
              ),
              Text(widget.post.likes!.length.toString()),
              SizedBox(
                width: 5,
              ),
              ReactionIcon(
                iconUrl: 'assets/svg/commenticon.svg',
                onClick: () {
                  setState(() {
                    showCommentBox = !showCommentBox;
                  });
                },
              ),
              Text(commentlength.toString()),
              SizedBox(
                width: 5,
              ),
              SizedBox(
                width: 5,
              ),
              // ReactionIcon(
              //     iconUrl: 'assets/svg/sendicon.svg',
              //     onClick: () {
              //       MyDialogs.comingSoon(
              //         context,
              //         bg: Colors.white,
              //         buttonLabels: {
              //           'label': 'Ok',
              //           'onClick': () {
              //             Navigator.pop(context);
              //           }
              //         },
              //       );
              //     }),
            ],
          ),
          SizedBox(
            width: 20,
          ),
          ReactionIcon(
            iconUrl: 'assets/svg/saveposticon.svg',
            iconHeight: 26,
            onClick: () async {
              var res = await BookmarkService.saveToBookMark(widget.post);
            },
          ),
        ],
      ),
    );
  }

  Future<void> likePost(postid, userid) async {
    // FocusScope.of(context).unfocus(); //this unfocusses the keybaord
    var postReaction = {
      "reactionType": 'like',
      "post_id": postid,
      "user_id": userid,
    };

    widget.socket.emit('postReaction', {
      "postReaction": postReaction,
    }); //sends data to back
  }

  void sendComment(postid, userid, comment) {
    var postReaction = {
      "reactionType": 'comment',
      "post_id": postid,
      "user_id": userid,
      "comment": comment,
    };

    widget.socket.emit('postReaction', {
      "postReaction": postReaction,
    });
    _controller.clear(); //clears the text in the text field
  }

  Widget loadingSkeleton() => Container(
        height: 260,
        margin: EdgeInsets.only(bottom: 10, top: 10),
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
                colors: mysocialblueGradient, begin: Alignment.topCenter)),
        child: Column(
          children: [
            Row(
              children: [
                Skeleton(
                  width: 70,
                  height: 70,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Skeleton(
                      width: size(context).width * 0.5,
                      height: 20,
                    ),
                    Skeleton(
                      width: size(context).width * 0.3,
                      height: 20,
                    ),
                  ],
                ),
              ],
            ),
            Skeleton(
              width: size(context).width * 0.95,
              height: size(context).width * 0.4,
            ),
          ],
        ),
      );
}
