import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/pages/cart/cart_page.dart';
import 'package:brainworld/services/cart_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:get/get.dart';

class MyAppMenuBar extends StatelessWidget implements PreferredSizeWidget {
  MyAppMenuBar({
    Key? key,
    required this.title,
    this.imageUrl,
    this.iconsColor,
    this.isBackButton = false,
    this.showRightIcons = true,
  }) : super(key: key);

  final String title;
  bool showRightIcons;
  bool isBackButton;
  Color? iconsColor;
  String? imageUrl;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    bool? showDrawer;
    final CartService cartController = Get.find();

    return AppBar(
      centerTitle: title != 'Home' ? false : true,
      title: title != 'Home'
          ? Text(
              title,
              style: TextStyle(
                color: Colors.black,
              ),
            )
          : Image.asset(
              'assets/images/brainworld-logo.png',
              height: 75,
              width: 75,
            ),
      backgroundColor: Colors.white,
      shadowColor: Colors.transparent,
      leading: Container(
          padding: EdgeInsets.only(left: 13),
          height: 10,
          width: 10,
          child: IconButton(
            onPressed: () => {
              if (!isBackButton)
                {Scaffold.of(context).openDrawer()}
              else if (isBackButton)
                {Navigator.pop(context)}
              else
                {Navigator.pop(context)}
            },
            icon: SvgPicture.asset(
                !isBackButton
                    ? 'assets/svg/menuicon.svg'
                    : isBackButton
                        ? 'assets/svg/arrowback.svg'
                        : imageUrl!,
                // height: 100,
                // fit: BoxFit.fill,
                color: iconsColor ?? Colors.black,
                semanticsLabel: 'A red up arrow'),
          )
          // : SizedBox(),
          ),
      actions: !showRightIcons
          ? []
          : [
              Obx(
                () => Container(
                  padding: EdgeInsets.only(right: 20),
                  height: 33,
                  // width: 33,
                  child: Center(
                    child: new Stack(
                      children: <Widget>[
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => {showCartBottomSheet(context)},
                              child: SvgPicture.asset('assets/svg/carticon.svg',
                                  height: 25,
                                  width: 25,
                                  // fit: BoxFit.fill,
                                  color: iconsColor,
                                  semanticsLabel: 'A red up arrow'),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            GestureDetector(
                              onTap: () => MyNavigate.navigatepushuntil(
                                  BottomNavigation(
                                    index: 5,
                                  ),
                                  context),
                              child: SvgPicture.asset(
                                  'assets/svg/profileicon.svg',
                                  height: 22,
                                  width: 22,
                                  color: iconsColor,
                                  semanticsLabel: 'A red up arrow'),
                            ),
                          ],
                        ),
                        Positioned(
                            // alignment: Alignment.bottomCenter,
                            right: 29,
                            top: 0,
                            child: GestureDetector(
                              onTap: () => {showCartBottomSheet(context)},
                              child: Container(
                                width: 15,
                                height: 15,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                    gradient: LinearGradient(
                                        colors: myOrangeGradientTransparent)),
                                child: Center(
                                    child: Text(
                                  '${cartController.cartItems.length}',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold),
                                )),
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ],
    );
  }
}
