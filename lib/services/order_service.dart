import 'dart:convert';

import 'package:brainworld/constants/api_utils_constants.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/books_model.dart';
import 'package:brainworld/models/cart_model.dart';
import 'package:brainworld/models/order_info.dart';
import 'package:brainworld/models/posts_model.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:path_provider/path_provider.dart';

class OrderService {
  static Future saveItem(item, itemType) async {
    // this route is to save free books, courses
    print('itemid');
    print(item['id']);
    var data = {
      "item": item,
      "itemType": itemType,
      "item_id": item['id'],
      "createdAt": DateTime.now().toString()
    };
    var user = await AuthService().getuserFromStorage();

    var response = await AuthService()
        .postData(data, 'payment/saveItem?token=' + user!.token!);
    var responseData = json.decode(response.body);
    print('responseData');
    print(responseData);

    Constants.showTaost(
        msg: responseData['message'],
        bgcolor: responseData['success'] ? success : danger);

    // print('responseData');
    return responseData;
  }

  static Future orderItems(cartItems, totalPrice) async {
    var user = await AuthService().getuserFromStorage();
    List items = [];
    for (var i = 0; i < cartItems.length; i++) {
      items.add(cartItems[i].toJson());
    }

    OrderInfo order = OrderInfo(
        order_id: generateRandomString(3) + DateTime.now().toIso8601String(),
        user_id: user!.id,
        userInfo: {
          'user_id': user.id,
          'email': user.email,
          'full_name': user.full_name
        },
        totalPrice: totalPrice,
        items: items);
    var res = await AuthService().postData(order.toJson(), 'payment/orderItem');
    var responseData = json.decode(res.body);
    Constants.showTaost(
        msg: responseData['message'],
        bgcolor: responseData['success'] ? success : danger);
    return responseData;
  }

  //get all purchased orders
  static Future getUserOrders() async {
    var user = await AuthService().getuserFromStorage();
    print('user from storage at orders');
    print(user!.toJson());
    var response = await AuthService()
        .postData({"token": user!.token}, 'payment/getUserOrders');
    var responseData = json.decode(response.body);
    var postMap = responseData['books'];
    print('responseData');
    print(responseData);
    return responseData;
  }

  static Future<List<PostsModel>> getUserPurchasedCourses() async {
    var ordersRequest = await OrderService.getUserOrders();

    var orderedCourses = ordersRequest['onCourses'];
    List<PostsModel> postsModel = [];
    for (var course in orderedCourses) {
      postsModel.add(PostsModel.fromJson(course));
    }
    return postsModel;
  }

  static Future<List<BookModel>> getUserPurchasedBooks() async {
    var ordersRequest = await OrderService.getUserOrders();

    var orderedBooks = ordersRequest['onBooks'];
    List<BookModel> booksModel = [];
    for (var book in orderedBooks) {
      booksModel.add(BookModel.fromJson(book));
    }
    return booksModel;
  }
}
