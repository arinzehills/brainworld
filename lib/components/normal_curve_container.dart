import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:brainworld/components/drawer.dart';
import 'package:flutter_svg/svg.dart';

class NormalCurveContainer extends StatelessWidget {
  String? pagetitle;
  Widget? widget;
  Widget? rightWidget;
  String? imageUrl;
  String? searchHint;
  double? container_radius;
  bool showDrawer;
  bool showBackButton;
  List<Color>? gradientColors;
  final double height;
  NormalCurveContainer({
    Key? key,
    this.pagetitle,
    this.widget,
    this.rightWidget,
    this.gradientColors,
    this.showDrawer = false,
    this.showBackButton = false,
    this.searchHint,
    this.container_radius,
    required this.height,
    this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.only(top: 0),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(container_radius ?? 110)),
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors ?? myblueGradient)),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (showDrawer || showBackButton)
                    IconButton(
                      onPressed: () => {
                        if (showBackButton)
                          {Navigator.pop(context)}
                        else if (imageUrl == null)
                          {Scaffold.of(context).openDrawer()}
                      },
                      icon: SvgPicture.asset(
                          showBackButton
                              ? 'assets/svg/arrowback.svg'
                              : imageUrl == null
                                  ? 'assets/svg/menuicon.svg'
                                  : imageUrl!,
                          // height: 10,
                          // fit: BoxFit.fill,
                          color: Colors.white,
                          semanticsLabel: 'A red up arrow'),
                    ),
                  Text(
                    pagetitle ?? '',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  Spacer(),
                  rightWidget ?? SizedBox(),
                ],
              ),
            ),
            SizedBox(
              height: 0,
            ),
            widget ?? SizedBox(),
          ]),
    );
  }
}
