import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/library/welcome/select_library.dart';
import 'package:flutter/material.dart';

class MyDialogs {
  static Future comingSoon(context, {bg, buttonLabels}) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: bg ?? myhomepageBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Container(
          height: 357,
          child: Center(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/dullbaby.png',
                height: 250,
                width: 290,
              ),
              Text(
                'Coming Soon..',
                style: TextStyle(
                    color: bg != null
                        ? Color.fromARGB(255, 17, 10, 157)
                        : Colors.white),
              ),
              SizedBox(
                height: 7,
              ),
              MyButton(
                placeHolder:
                    buttonLabels != null ? buttonLabels['label'] : 'View Demo',
                height: 55,
                isGradientButton: true,
                isOval: true,
                gradientColors: myOrangeGradientTransparent,
                widthRatio: 0.70,
                pressed: buttonLabels != null
                    ? buttonLabels['onClick']
                    : () async {
                        // Get.to(StartNewClass());
                        // comingSoon(context);
                        Navigator.pop(context);
                        showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return WillPopScope(
                                onWillPop: () async {
                                  return true;
                                  // return
                                  // Navigator.of(context).pushAndRemoveUntil(
                                  //   MaterialPageRoute(builder: (context) =>
                                  //   Authenticated()),
                                  //    (Route<dynamic> route) => false);
                                },
                                child: Center(
                                    child: SelectLibrary(
                                  title: "PLACE ORDER",
                                )),
                              );
                            });
                      },
              ),
            ],
          )),
        ),
      ),
    );
  }

  static Future generalDialog(context,
      {bg, buttonLabels, double? height, message}) {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
            backgroundColor: bg ?? Color.fromARGB(255, 203, 222, 254),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            content: Container(
              height: height ?? 357,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.info,
                        size: 52,
                        color: Color.fromARGB(255, 255, 255, 255),
                      )),
                  Constants.topMargin(20),
                  Text(message ?? 'Data Text here...'),
                  Spacer(),
                  Row(
                    children: [
                      MyButton(
                        placeHolder: 'No',
                        widthRatio: 0.25,
                        pressed: () => Navigator.pop(context),
                        gradientColors: myOrangeGradientTransparent,
                      ),
                      Spacer(),
                      MyButton(
                        placeHolder: 'Yes',
                        widthRatio: 0.25,
                        pressed: buttonLabels != null
                            ? buttonLabels['onClick']
                            : () {},
                        gradientColors: myblueGradientTransparent,
                      )
                    ],
                  )
                ],
              ),
            )));
  }
}
