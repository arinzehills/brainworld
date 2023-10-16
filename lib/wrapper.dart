import 'dart:async';
import 'dart:io';
import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/custom_splash.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/auth_screens/login.dart';
import 'package:brainworld/pages/getstarted_page.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class Wrapper extends StatefulWidget {
  User user;
  Wrapper({required this.user});
  @override
  _WrapperState createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  @override
  Widget build(BuildContext context) {
    print('user');
    print(widget.user);
    if (widget.user == null) {
      // User is not logged in
      return Login();
    } else {
      // User is logged in, show home screen
      return BottomNavigation();
    }
    // } else {
    //   return Scaffold(body: Loading()); // or a loading screen
    // }
  }
}
