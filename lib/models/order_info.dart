import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';

class OrderInfo {
  // final String role;

  final String? order_id;
  final String user_id; //buyer of course/item
  final Map<String, dynamic> userInfo; //address email, etc

  final List items;
  final String totalPrice;
  final String? orderType; //either course or book
  final String? createdAt;

  // final String? profilePhoto;

  OrderInfo({
    this.order_id,
    required this.user_id,
    required this.userInfo,
    // required this.orderType, //title of the course
    required this.items,
    required this.totalPrice,
    this.orderType,
    this.createdAt,
    // this.profilePhoto
  });
  static OrderInfo fromJson(Map<String, dynamic> json) => OrderInfo(
        order_id: json['order_id'],
        user_id: json['user_id'],
        userInfo: json['userInfo'],
        items: json['items'],
        totalPrice: json['totalPrice'],
        orderType: json[
            'orderType'], //book or course or all or classroom subscription, library purchase
        createdAt: MyDateFormatter.dateFormatter(
          datetime:
              DateTime.parse(json['createdAt'] ?? '2022-11-02 19:10:31.998691'),
        ),
      );

  Map<String, dynamic> toJson() => {
        'order_id': order_id,
        'user_id': user_id,
        'userInfo': userInfo,
        'totalPrice': totalPrice,
        'items': items,
        'orderType': orderType,
        "createdAt": DateTime.now().toString()
      };
}
