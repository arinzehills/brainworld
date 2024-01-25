import 'dart:convert';

BookModel BookModelFromJson(String str) => BookModel.fromJson(json.decode(str));

String BookModelToJson(BookModel data) => json.encode(data.toJson());

class BookModel {
  BookModel({
    this.id,
    this.usersId,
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
  String? usersId;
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
        usersId: json["usersId"],
        title: json["title"],
        author: json["author"] ?? '',
        description: json["description"] ?? '',
        category: json["category"] ?? '',
        price: json["price"] ?? '',
        copyType: json["copyType"] ?? '',
        bookCoverImageURL: json["bookCoverImageURL"],
        bookURL: json["bookURL"],
        filename: json["filename"], //wether file or image
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "usersId": usersId,
        "title": title,
        "description": description,
        "author": author,
        "copyType": copyType,
        "category": category,
        "bookCoverImageURL": bookCoverImageURL,
        "bookURL": bookURL,
        "filename": filename,
        "createdAt": createdAt,
      };
}
