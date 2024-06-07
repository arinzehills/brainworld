import 'dart:convert';

import 'dart:io';

import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';

CartModel chatModelFromJson(String str) => CartModel.fromJson(json.decode(str));

String chatModelToJson(CartModel data) => json.encode(data.toJson());

class CartModel {
  CartModel({
    required this.item_user_id, //id of the person who made the post or has the book
    required this.item_id,
    required this.title,
    required this.price,
    required this.itemType,
    this.imageUrl,
    this.postedBy,
  });

  String item_user_id; //this is the user that made the post
  String? current_item_user_id; //this is the user placing order
  String? item_id;
  String title;
  String price;
  String itemType; //either course or book
  String? imageUrl;
  String? postedBy;

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
      item_user_id: json["user_id"] ?? '',
      item_id: json["post_id"],
      title: json["title"],
      price: json["price"] ?? '',
      imageUrl: json["imageUrl"],
      itemType: json["itemType"],
      postedBy: json["postedBy"]
      // MyDateFormatter.dateFormatter(
      //   datetime:
      //       DateTime.parse(json['postedBy'] ?? '2022-11-02 19:10:31.998691'),
      // ),
      );

  Map<String, dynamic> toJson() => {
        "item_user_id": item_user_id,
        "item_id": item_id,
        "title": title,
        "price": price,
        "imageUrl": imageUrl,
        // "postedBy": DateTime.now().toString(),
        "postedBy": postedBy,
        "itemType": itemType,
      };
}
