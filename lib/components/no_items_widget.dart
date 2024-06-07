import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';

class NoItemsWidget extends StatelessWidget {
  const NoItemsWidget(
      {Key? key,
      this.message,
      this.isComingSoon = false,
      this.showButton = true})
      : super(key: key);
  final bool isComingSoon, showButton;
  final String? message;
  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 230,
      padding: EdgeInsets.symmetric(vertical: 20),
      // color: Colors.red,
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(colors: [
            Color.fromARGB(35, 34, 86, 255),
            Color.fromARGB(65, 20, 118, 255)
          ], begin: Alignment.topCenter)),
      child: Column(
        children: [
          Image.asset('assets/images/dullbaby.png'),
          isComingSoon ? SizedBox() : Text(message ?? 'No Courses Purchased'),
          SizedBox(
            height: 10,
          ),
          if (showButton)
            MyButton(
                placeHolder: isComingSoon ? "Coming Soon" : "Start",
                pressed: () {},
                isOval: true,
                widthRatio: 0.5,
                isGradientButton: true,
                gradientColors: myOrangeGradientTransparent)
        ],
      ),
    );
  }
}
