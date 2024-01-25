import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/custom_splash.dart';
import 'package:brainworld/providers/exams_provider.dart';

import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/cart_service.dart';
import 'package:brainworld/wrapper.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider<ExamsProvider>(
      create: (context) => ExamsProvider(),
    ),
  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);
  // This widget is the root of your application.
  final CartService controller = Get.put(CartService());
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Brain World',
      home: CustomSplashScreen(),
    );
  }
}
