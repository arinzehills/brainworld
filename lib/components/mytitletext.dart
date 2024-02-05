import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';

class MyTitleText extends StatelessWidget {
  const MyTitleText({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0).copyWith(left: 16, top: 0),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(colors: myblueGradientTransparent)),
            margin: EdgeInsets.only(right: 4),
            height: 14,
            width: 6,
          ),
          Text(
            title ?? 'All books',
            style: TextStyle(
                color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
