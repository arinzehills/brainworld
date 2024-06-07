import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';

class MessageField {
  static final String createdAt = 'createdAt';
}

class UsersMessage {
  final String? id;
  final String sendersId;
  final String recieversId;
  final String? recieversEmail;
  final String? name;
  final String? fileName;
  final String messageText;
  final String type;
  final String? imageURL;
  final String? sentAt;
  final bool isDeleted;

  const UsersMessage(
      {this.id,
      required this.sendersId,
      required this.recieversId,
      this.recieversEmail,
      this.type = '',
      this.name,
      this.fileName,
      required this.messageText,
      this.imageURL,
      this.sentAt,
      this.isDeleted = false});

  static UsersMessage fromJson(Map<String, dynamic> json) => UsersMessage(
      id: json['_id'],
      sendersId: json['sendersId'],
      recieversId: json['recieversId'],
      recieversEmail: json['recieversEmail'],
      name: json['name'],
      fileName: json['fileName'],
      messageText: json['messageText'],
      type: json['messageText'],
      imageURL: json['imageURL'],
      sentAt: MyDateFormatter.dateFormatter(
          datetime: DateTime.parse(json['sentAt']), showHours: true),
      isDeleted: json['isDeleted']
      // createdAt:
      // DateTime.fromMillisecondsSinceEpoch(json['createdAt'] * 1000),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'recieversId': recieversId,
        'recieversEmail': recieversEmail,
        'type': type,
        'name': name,
        'fileName': fileName,
        'messageText': messageText,
        'imageURL': imageURL,
        'sentAt': DateTime.now().toString(),
        'isDeleted': isDeleted
      };
}
