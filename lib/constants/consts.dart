import 'dart:math';

import 'package:fluttertoast/fluttertoast.dart';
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

  static Widget rightMargin(double margin) {
    return Container(
      margin: EdgeInsets.only(right: margin),
    );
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

  static Widget myText(text, {type, italize = false, color, maxLines, align}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Text(
          text ?? 'text',
          maxLines: maxLines,
          textAlign: align,
          style: TextStyle(
              fontStyle: italize ? FontStyle.italic : null,
              overflow: TextOverflow.ellipsis,
              color: color,
              fontWeight:
                  type == 'Big' || type == 'Medium' ? FontWeight.w600 : null,
              fontSize: type == 'Big'
                  ? 20
                  : type == 'Medium'
                      ? 16
                      : type == 'Normal'
                          ? 14
                          : 12),
        ),
      );

  static showSnackbarMessage(message, context, {color}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: color ?? myhomepageBlue,
        content: Text(message ?? 'Logged In Successfully')));
  }

  static statusText(status, {isCircular = true}) {
    Color textColor = status == 'success'
        ? success
        : status == 'failed'
            ? danger
            : status == 'pending'
                ? Colors.orangeAccent
                : Colors.blueAccent; //reversed
    return Container(
      // height: 5,
      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
      decoration: BoxDecoration(
          color: textColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10).copyWith(
            topLeft: !isCircular ? Radius.zero : Radius.circular(10),
          )),
      child: Constants.myText(
        status,
        color: textColor,
      ),
    );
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

  static showTaost({msg, ToastGravity? position, bgcolor}) {
    return Fluttertoast.showToast(
        gravity: position ?? ToastGravity.TOP,
        msg: msg ?? "Post updated",
        backgroundColor: bgcolor ?? myhomepageBlue,
        textColor: Colors.white,
        fontSize: 16.0);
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

  static final myBoxShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      offset: const Offset(
        5.0,
        5.0,
      ),
      blurRadius: 50.0,
      spreadRadius: 2.0,
    ),
  ];
}
