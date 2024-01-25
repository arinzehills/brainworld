import 'dart:convert';

import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/posts_model.dart';
import 'package:brainworld/pages/upload/post_detail.dart';
import 'package:brainworld/pages/user/bookmarks_page.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookmarkService {
  static Future? saveToBookMark(PostsModel post) async {
    var user = await AuthService().getuserFromStorage();
    var res = await AuthService().postData({'post_id': post.post_id},
        'bookmarks/savePostToBookMark?token=' + user!.token!);
    var resJson = json.decode(res.body);
    print('resJson');
    print(resJson);
    if (resJson['success']) {
      alert();
    } else {
      print('error to post');
    }
    return null;
  }

  static Future<List>? getUserBookMarks() async {
    var user = await AuthService().getuserFromStorage();

    var res = await AuthService().postData({'user_id': user!.id},
        'bookmarks/getUserBookMarks?token=' + user.token!);
    var resJson = json.decode(res.body);
    print('resJson');
    print(resJson);

    return resJson['post'];
  }

  static Future? delete(post_id) async {
    var user = await AuthService().getuserFromStorage();

    var res = await AuthService().postData({'post_id': post_id},
        'bookmarks/deleteUserBookmark?token=' + user!.token!);
    var resJson = json.decode(res.body);
    print('resJson');
    print(resJson);

    return resJson;
  }

  static alert() {
    Get.snackbar('', '',
        // "You have added a product with ${cartItem.courseType}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: myhomepageOrange.withOpacity(0.5),
        messageText: Container(
          child: Row(
            children: [
              Flexible(child: Text('You have added the post to book marks ')),
              MyButton(
                  placeHolder: 'View',
                  isOval: true,
                  widthRatio: 0.3,
                  gradientColors: myblueGradient,
                  pressed: () {
                    Get.to(
                      BottomNavigation(
                        index: 5,
                      ),
                    );
                    Get.to(BookMarksPage());
                  }),
            ],
          ),
        ),
        duration: Duration(seconds: 9));
  }
}
