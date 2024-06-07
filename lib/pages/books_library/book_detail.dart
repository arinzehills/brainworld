import 'package:brainworld/components/my_cachednetwork_image.dart';
import 'package:brainworld/components/my_networkimage.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/mytitletext.dart';
import 'package:brainworld/components/profile_user_widget.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:iconly/iconly.dart';
import 'package:brainworld/models/books_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BookDetail extends StatefulWidget {
  const BookDetail({super.key, required this.book});
  final BookModel book;
  @override
  State<BookDetail> createState() => _BookDetailState();
}

class _BookDetailState extends State<BookDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MyAppMenuBar(
          title: '',
          imageUrl: 'assets/svg/arrowback.svg',
          iconsColor: myhomepageBlue,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                  gradient:
                      LinearGradient(colors: myOrangeGradientTransparent)),
              height: size(context).height * 0.18,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyCachedNetworkImage(
                    imgUrl: widget.book.bookCoverImageURL,
                    // height: 70,
                    withCover: false,
                    // width: 50,
                  ),
                  Container(
                    height: size(context).height * 0.14,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 18.0),
                          child: Constants.myText(widget.book.title),
                        ),
                        // Constants.myText('By ' + widget.book.author!),
                        ProfileUserWidget(
                          userId: widget.book.user_id!,
                          // comment: 'Brain World',
                          containerWidthRatio: 0.65,
                          // imageUrl: widget.post.imageUrl,
                          imageHeight: 30,
                          imageWidth: 30,
                          skeltonWidth: 30,

                          subTitle: widget.book.createdAt,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTitleText(title: 'About Book'),
                  Constants.myText(widget.book.description),
                ],
              ),
            )
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // MyNavigate.navigatejustpush(AddPoll(), context);
          },
          backgroundColor: Colors.transparent,
          child: Container(
            width: 60,
            height: 60,
            padding: EdgeInsets.all(15),
            child: Icon(widget.book.price == '0'
                ? IconlyBold.arrow_down
                : IconlyBold.buy),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: myblueGradientTransparent)),
          ),
        ));
  }
}
