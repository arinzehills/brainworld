import 'dart:convert';

import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';

ChatUsers chatUsersFromJson(String str) => ChatUsers.fromJson(json.decode(str));

String chatUsersToJson(ChatUsers data) => json.encode(data.toJson());

class ChatUsers {
  ChatUsers({
    this.id,
    this.sendersId,
    this.sendersEmail,
    this.recieversId,
    this.recieversEmail,
    this.sentAt,
    this.messageText,
  });

  String? id;
  String? sendersId;
  String? sendersEmail;
  String? recieversId;
  String? recieversEmail;
  String? sentAt;
  String? messageText;

  factory ChatUsers.fromJson(Map<String, dynamic> json) => ChatUsers(
        id: json["id"],
        sendersId: json["sendersId"],
        // sendersEmail: json["sendersEmail"],
        recieversId: json["recieversId"],
        recieversEmail: json["recieversEmail"],
        // sentAt: json["sentAt"],
        sentAt: MyDateFormatter.dateFormatter(
          showOnlyTime: true,
          datetime:
              DateTime.parse(json['sentAt'] ?? '2022-11-02 19:10:31.998691'),
        ),
        messageText: json["messageText"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sendersId": sendersId,
        "sendersEmail": sendersEmail,
        "recieversId": recieversId,
        "recieversEmail": recieversEmail,
        "sentAt": sentAt,
        "messageText": messageText,
      };
}
