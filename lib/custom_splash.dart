import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/wrapper.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomSplashScreen extends StatefulWidget {
  @override
  _CustomSplashScreenState createState() => _CustomSplashScreenState();
}

class _CustomSplashScreenState extends State<CustomSplashScreen>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    // Wait for 5 seconds before navigating to the main screen

    Future.delayed(const Duration(seconds: 5), () {
      try {
        // Navigate to the main screen
        Navigator.of(context)
            .pushReplacement(CupertinoPageRoute(builder: (ctx) => Wrapper()));
      } catch (e) {
        print("Error navigating to the main screen: $e");
      }
    });
  }

  @override
  void dispose() {
    // _animation.isDismissed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // print(isCreator);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(colors: myOrangeGradientTransparent)),
        child: Center(
            child: Loading(
          isTransparent: true,
        )),
      ),
    );
  }
}
