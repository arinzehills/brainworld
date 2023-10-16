import 'dart:math';

import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:lottie/lottie.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';

class Constants {
  //App related strings

  Constants._();
  static const double padding = 20;
  static const double avatarRadius = 45;
  static String appName = 'Flutter Ebook App';

  static formatBytes(bytes, decimals) {
    if (bytes == 0) return 0.0;
    var k = 1024,
        dm = decimals <= 0 ? 0 : decimals,
        sizes = ['Bytes', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'],
        i = (log(bytes) / log(k)).floor();
    return (((bytes / pow(k, i)).toStringAsFixed(dm)) + ' ' + sizes[i]);
  }

  static Widget topMargin(double margin) {
    return Container(
      margin: EdgeInsets.only(top: margin),
    );
  }

  static Widget leftMargin(double margin) {
    return Container(
      margin: EdgeInsets.only(left: margin),
    );
  }

  static Widget errorText(String error) {
    return Text(
      error,
      style: TextStyle(color: Colors.red),
    );
  }

  static Widget myText(text, {type, italize = false, color}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          text ?? 'text',
          style: TextStyle(
              fontStyle: italize ? FontStyle.italic : null,
              color: color,
              fontWeight:
                  type == 'Big' || type == 'Medium' ? FontWeight.w600 : null,
              fontSize: type == 'Big'
                  ? 20
                  : type == 'Medium'
                      ? 17
                      : 15),
        ),
      );

  static showSnackbarMessage(message, context, {color}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: color ?? myhomepageBlue,
        content: Text(message ?? 'Logged In Successfully')));
  }

  static lottieSuccessStatus(BuildContext context,
      {bool isSuccess = true, message}) {
    return SizedBox(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(
            'images/lottie/${isSuccess ? 'success.json' : 'error.json'}',
            height: 180,
            width: 180),
        Text(
          message ?? '',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12),
        )
      ],
    ));
  }

  static Future showLoader(context, {message}) async {
    bool result = await InternetConnectionChecker().hasConnection;

    if (result == true) {
      showDialog(
        barrierColor: Colors.white70,
        context: context,
        builder: (context) => Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: Loading()),
      );
    } else {
      Text(
          "`Ooops! It seems you're not connected to the internet. Kindly confirm that you are connected to an active internet connection and try again. Thank you.`");
    }
  }

  static final myBoxDecoration =
      BoxDecoration(gradient: LinearGradient(colors: myOrangeGradient));
}
