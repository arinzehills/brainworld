import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class LabTestIntro extends StatelessWidget {
  const LabTestIntro(
      {super.key,
      required this.title,
      required this.introImage,
      required this.labExplanationWidget});
  final Widget labExplanationWidget;
  final String title;
  final String? introImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Color.fromARGB(255, 183, 213, 255),
            // elevation: 0,
            pinned: true,
            // floating: true,
            // stretch: true,
            toolbarHeight: 70,
            // centerTitle: false,
            expandedHeight: 200,
            // collapsedHeight: 250,
            flexibleSpace: Stack(
              children: [
                Positioned.fill(
                  // stretchModes: [StretchMode.blurBackground],
                  child: CachedNetworkImage(
                    imageUrl: introImage ??
                        "https://brainworldinc.com/mobileimages/labslide1.jpg",
                    width: double.maxFinite,
                    fit: BoxFit.cover,
                  ),
                  //     Image.asset(
                  //   'assets/images/girlwithpc.png',
                  //   width: double.maxFinite,
                  //   fit: BoxFit.cover,
                  // )
                ),
              ],
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: true,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Scrollbar(
                child: ListView(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title, //this variable has a huge string.
                      style: new TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 25),
                    ),
                    Constants.topMargin(15),
                    labExplanationWidget
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
