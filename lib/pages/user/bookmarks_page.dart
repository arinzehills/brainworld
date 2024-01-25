import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/no_items_widget.dart';
import 'package:brainworld/components/profile_user_widget.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/mydialogs.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/homepage/components/reactionicon.dart';
import 'package:brainworld/services/bookmark_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class BookMarksPage extends StatefulWidget {
  const BookMarksPage({super.key});

  @override
  State<BookMarksPage> createState() => _BookMarksPageState();
}

class _BookMarksPageState extends State<BookMarksPage> {
  var choices = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: MyAppMenuBar(
        title: 'Book Marks',
        imageUrl: 'assets/svg/arrowback.svg',
        iconsColor: myhomepageBlue,
      ),
      body: Container(
        // height: size(context).height * 0.98,
        child: SingleChildScrollView(
          child: FutureBuilder(
              future: BookmarkService.getUserBookMarks(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Loading(
                    message: "Fetching user's exams",
                  );
                } else if (!snapshot.hasData) {
                  return Center(child: Text('No data available,error!!!'));
                } else if (snapshot.data!.length == 0) {
                  return NoItemsWidget(message: 'You have no saved Book marks');
                }
                return Padding(
                  padding: const EdgeInsets.all(10.0).copyWith(top: 5),
                  child: GridView.count(
                      shrinkWrap: true,
                      padding: EdgeInsets.all(1),
                      childAspectRatio: (1 / .90),
                      crossAxisCount: 2,
                      // crossAxisSpacing: 10.0,
                      // mainAxisSpacing: 10.0,
                      physics: NeverScrollableScrollPhysics(),
                      children: List.generate(snapshot.data!.length, (index) {
                        return Center(
                          child: bookMarkItem(snapshot.data![index]),
                        );
                      })),
                );
              }),
        ),
      ),
    );
  }

  onDeleteItem(post_id) async {
    var res = await BookmarkService.delete(post_id['post_id']);
    print(res);
    if (res['success']) {
      Fluttertoast.showToast(msg: 'Deleted', backgroundColor: success);
    } else {
      Fluttertoast.showToast(msg: 'Error', backgroundColor: myhomepageOrange);
    }
    Navigator.pop(context);
    setState(() => {});
  }

  Widget bookMarkItem(post) {
    return Container(
      height: 150,
      // width: size(context).width * 0.8,
      decoration: BoxDecoration(
          color: myhomepageBlue.withOpacity(0.2),
          borderRadius: BorderRadius.circular(5)),
      margin: EdgeInsets.symmetric(vertical: 15, horizontal: 6),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Constants.topMargin(10),
          Image.asset(
            'assets/images/womanwithlaptop.jpeg',
            // height: 120,
            width: size(context).width * 0.4,
          ),
          Constants.topMargin(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ReactionIcon(
                iconUrl: 'assets/svg/saveposticon.svg',
                iconHeight: 26,
                onClick: () async {
                  MyDialogs.generalDialog(context,
                      message: 'Remove item from Bookmark?',
                      height: 300,
                      buttonLabels: {'onClick': () => onDeleteItem(post)});
                  // var res = await BookmarkService.saveToBookMark(widget.post);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
