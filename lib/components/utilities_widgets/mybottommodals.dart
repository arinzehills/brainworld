import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/components/utilities_widgets/skeleton.dart';
import 'package:brainworld/components/utilities_widgets/url_to_readable.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/controllers/post_controller.dart';
import 'package:brainworld/models/books_model.dart';
import 'package:brainworld/models/cart_model.dart';
import 'package:brainworld/models/posts_model.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/books_library/book_detail.dart';
import 'package:brainworld/pages/upload/add_post.dart';
import 'package:brainworld/pages/upload/course/course_desc.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/cart_service.dart';
import 'package:brainworld/services/order_service.dart';
import 'package:brainworld/services/upload_service.dart';
import 'package:brainworld/socket_function/post.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:socket_io_client/socket_io_client.dart';

void courseDetailsBottomSheet(
    {required context,
    required PostsModel course,
    PostsController? postsController,
    Socket? socket,
    required cartController}) {
  var courseJson = course.toJson();
  courseJson['itemType'] = course.postType;
  courseJson['imageUrl'] =
      UrlToReadable.urlToReadableURL(course.videoURL!, '.png');
// print('courseJson');
//   print(courseJson);

  CartModel cartModel = CartModel.fromJson(courseJson);
  print('courseJson');
  print(courseJson);
  print('cartModel');
  print(cartModel.toJson());

  showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      builder: (context) {
        return FutureBuilder(
            future: AuthService().getuserFromStorage(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Loading();
              }
              bool isOwner = snapshot.data!.id == course.user_id;
              return Container(
                padding: EdgeInsets.all(30).copyWith(top: 10),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(left: 13.0),
                              child: GradientText('Options',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20),
                                  gradient: LinearGradient(
                                    colors: [
                                      myhomepageBlue,
                                      myhomepageLightBlue
                                    ],
                                  ))),
                          RadiantGradientMask(
                            child: IconButton(
                              icon: Icon(
                                IconlyBold.close_square,
                                color: Colors.blue,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyButton(
                            placeHolder: isOwner ? "Delete" : 'See details',
                            widthRatio: 0.39,
                            isGradientButton: true,
                            gradientColors: myOrangeGradientTransparent,
                            pressed: () {
                              isOwner
                                  ? {
                                      PostSocketFunctions().deletePost(
                                          course.post_id,
                                          course.user_id,
                                          socket),
                                      Navigator.pop(context)
                                    }
                                  : Get.to(CourseDescPage(
                                      course: course,
                                      // socket: socket!,
                                    ));
                            },
                          ),
                          MyButton(
                            placeHolder: course.postType == 'course' && isOwner
                                ? "View"
                                : isOwner
                                    ? "Edit"
                                    : 'Add to cart',
                            widthRatio: 0.42,
                            isGradientButton: true,
                            gradientColors: myblueGradientTransparent,
                            pressed: () {
                              course.postType == 'course' && isOwner
                                  ? Get.to(CourseDescPage(
                                      // socket: socket!,
                                      course: course))
                                  : isOwner
                                      ? Get.to(AddPost(post: course))
                                      : cartController.addCourse(cartModel);
                            },
                          ),
                        ],
                      ),
                    ]),
              );
            });
      });
}

Future<void> bookDetailsBottomSheet(
    {context,
    required BookModel book,
    CartModel? cartItem,
    // required PostsController postsController,
    CartService? cartController}) {
  bool loading = false;
  bool loadingSave = false;

  return showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          return FutureBuilder<User?>(
              future: AuthService().getuserFromStorage(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
                bool isOwner = snapshot.data!.id == book.user_id;
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              book.price == '0'
                                  ? 'Add to your courses'
                                  : 'Purchase',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 18),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.cancel,
                                color: Colors.black,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                        if (isOwner)
                          Container(
                            height: 70,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: white,
                                boxShadow: Constants.myBoxShadow),
                            child: Center(
                              child: loading
                                  ? CircularProgressIndicator()
                                  : ListTile(
                                      onTap: () async {
                                        setState((() => loading = true));
                                        await UploadService().deleteBook(book);
                                        setState((() => loading = false));
                                        Navigator.pop(context);
                                      },
                                      leading: Constants.myText('Delete',
                                          type: 'Medium'),
                                      trailing: Icon(IconlyBold.delete),
                                    ),
                            ),
                          ),
                        Constants.topMargin(30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyButton(
                              widthRatio: 0.4,
                              height: 50,
                              placeHolder: 'See Details',
                              gradientColors: myblueGradientTransparent,
                              pressed: () {
                                Get.to(BookDetail(
                                  book: book,
                                ));
                              },
                            ),
                            MyButton(
                              height: 50,
                              widthRatio: 0.4,
                              withBorder: true,
                              loadingState: loadingSave,
                              gradientColors: myOrangeGradientTransparent,
                              placeHolder:
                                  book.price == '0' ? 'Save' : 'Add to Cart',
                              pressed: () async {
                                book.price != '0'
                                    ? cartController!.addCourse(cartItem!)
                                    : () async {
                                        setState((() => loadingSave = true));
                                        await OrderService.saveItem(
                                            book.toJson(), 'book');
                                        setState((() => loadingSave = false));
                                        Navigator.pop(context);
                                      }(); // <- Call the function here
                              },
                            ),
                            // book.price == '0'
                            //     ? SizedBox()
                            //     :
                          ],
                        ),
                        Constants.topMargin(30)
                      ]),
                );
              });
        });
      }).then((value) => {});
}
