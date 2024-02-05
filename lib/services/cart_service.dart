import 'dart:convert';

import 'package:brainworld/constants/api_utils_constants.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/cart_model.dart';
import 'package:brainworld/models/order_info.dart';
import 'package:brainworld/models/posts_model.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartService extends GetxController {
  var _cartItems = {}.obs;

  void addCourse(CartModel cartItem) {
    if (_cartItems.containsKey(cartItem)) {
      Get.snackbar('Item  already in cart',
          'You have added the ${cartItem.title} to the cart ',
          // "You have added a product with ${cartItem.courseType}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: myhomepageBlue.withOpacity(0.5),
          colorText: Colors.white,
          duration: Duration(seconds: 1));
    } else {
      _cartItems[cartItem] = 1;

      Get.snackbar('Item added to cart',
          'You have added the ${cartItem.title} to the cart ',
          // "You have added a product with ${cartItem.courseType}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: myhomepageBlue.withOpacity(0.5),
          colorText: Colors.white,
          duration: Duration(milliseconds: 800));
    }
  }

  void removeCourse(CartModel cartItem) {
    if (_cartItems.containsKey(cartItem)) {
      _cartItems.removeWhere((key, value) => key == cartItem);
      Get.snackbar(
          'Item removed', 'You have remove the ${cartItem.title} from cart ',
          // "You have added a product with ${cartItem.courseType}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: myhomepageBlue.withOpacity(0.5),
          colorText: Colors.white,
          duration: Duration(milliseconds: 900));
    }
  }

  void removeAllCourses() {
    _cartItems.clear();
  }

  get cartItems => _cartItems;

  get total => _cartItems.entries
      .map((cartItem) => int.parse(cartItem.key.price))
      .toList()
      .reduce(
        (value, element) => value + element,
      )
      .toString();
}
