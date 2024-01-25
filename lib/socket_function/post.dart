import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PostSocketFunctions {
  void deletePost(postid, userid, socket) {
    var postReaction = {
      "reactionType": 'delete',
      "post_id": postid,
      "user_id": userid,
    };

    socket.emit('postReaction', {
      "postReaction": postReaction,
    });
    Fluttertoast.showToast(
        gravity: ToastGravity.TOP,
        msg: "Post Deleted",
        backgroundColor: myhomepageBlue,
        textColor: Colors.white,
        fontSize: 16.0);
  }
}
