import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:provider/provider.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/models/user.dart';
import 'package:flutter/material.dart';

final iconsColor = const Color(0xffC9C4C4);
// final generalUrl = "http://192.168.27.208:3000/api";
// final socketUrl = "http://192.168.27.208";
final generalUrl = "https://brainworld-api.onrender.com/api";
final socketUrl = "https://brainworld-api.onrender.com";
// final socketUrl = "http://10.0.2.2:3000";
// final socketUrl = "http://localhost:3000";
// final generalUrl = "http://localhost:3000/api";
final textGreyColor = const Color(0xff4B4949);
final transparentGrey = const Color(0xffC9C4C4);
final success = const Color(0xff41f1b6);
final danger = Color.fromARGB(255, 251, 90, 90);
final white = Colors.white;
// final welcomepageBlue= const Color(0xff0837ff);
// final welcomepageLightBlue= const Color(0xff00dcff);
final myhomepageBlue = const Color(0xff2255FF);
final myhomepageLightBlue = const Color(0xff1477FF);
final myhomepageOrange = const Color(0xffFF5800);
final myhomepageLightOrange = const Color(0xffFF1453);
final mysocialblueGradient = [
  Color.fromARGB(35, 34, 86, 255),
  Color.fromARGB(65, 20, 118, 255)
];
final myblueGradient = [myhomepageBlue, myhomepageLightBlue];
final myblueGradientTransparent = [
  myhomepageBlue.withOpacity(0.73),
  myhomepageLightBlue
];
final myOrangeGradient = [myhomepageOrange, myhomepageLightOrange];
final myOrangeGradientTransparent = [
  myhomepageOrange.withOpacity(0.59),
  myhomepageLightOrange.withOpacity(0.38)
];

var textFieldDecoration = InputDecoration(
  hintStyle: TextStyle(
    color: const Color(0xff626262),
  ),
  filled: true,
  fillColor: Color.fromARGB(144, 170, 198, 255),
  focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.white),
    borderRadius: BorderRadius.circular(10.0),
  ),
  enabledBorder: UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.white),
    borderRadius: BorderRadius.circular(10.0),
  ),
);
GradientText generalGText({text, double? fontSize}) {
  return GradientText(
    text,
    style: TextStyle(fontSize: fontSize ?? 35, fontWeight: FontWeight.bold),
    gradient: LinearGradient(
        begin: Alignment.centerRight,
        end: Alignment.bottomRight,
        colors: [
          myhomepageLightBlue,
          const Color(0xff0837ff),
        ]),
  );
}

Size size(context) => MediaQuery.of(context).size;
User user(context) => Provider.of<User>(context, listen: false);

//for loading pop up

//snackbar
snackBar(page, context, text) {
  MyNavigate.navigatejustpush(page, context);
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: myhomepageBlue,
      content: Text(text ?? 'Logged In Successfully')));
}

snackBarWithoutNavigation(context, text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: myhomepageBlue, content: Text(text ?? 'Your Message')));
}
