import 'dart:convert';

import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';

BookModel BookModelFromJson(String str) => BookModel.fromJson(json.decode(str));

String BookModelToJson(BookModel data) => json.encode(data.toJson());

class BookModel {
  BookModel({
    this.id,
    this.user_id,
    required this.title,
    this.author,
    this.description,
    this.category,
    this.copyType,
    required this.price,
    this.bookCoverImageURL,
    this.bookURL,
    this.filename,
    this.createdAt,
  });

  String? id;
  String? user_id;
  String title;
  String? description;
  String? category;
  String? author;
  String? copyType;
  String price;
  String? bookCoverImageURL;
  String? bookURL;
  String? filename;
  String? createdAt;

  factory BookModel.fromJson(Map<String, dynamic> json) => BookModel(
        id: json["_id"],
        user_id: json["user_id"],
        title: json["title"],
        author: json["author"] ?? '',
        description: json["description"] ?? '',
        category: json["category"] ?? '',
        price: json["price"] ?? '',
        copyType: json["copyType"] ?? '',
        bookCoverImageURL: json["bookCoverImageURL"],
        bookURL: json["bookURL"],
        filename: json["filename"], //wether file or image
        createdAt: MyDateFormatter.dateFormatter(
          datetime:
              DateTime.parse(json['createdAt'] ?? '2022-11-02 19:10:31.998691'),
        ),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": user_id,
        "title": title,
        "author": author,
        "description": description,
        "category": category,
        "price": price,
        "copyType": copyType,
        "bookCoverImageURL": bookCoverImageURL,
        "bookURL": bookURL,
        "filename": filename,
        "createdAt": createdAt,
      };
}
