import 'dart:convert';

import 'dart:io';

import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';

class ExamQuestionModel {
  String? id;
  // String user_id; //examsID
  String? question; //this is the user placing order
  String? answer;
  List options;
  ExamQuestionModel({
    this.id,
    this.question,
    this.answer,
    required this.options,
  });

  factory ExamQuestionModel.fromJson(Map<String, dynamic> json) {
    return ExamQuestionModel(
      id: json["_id"],
      question: json["question"],
      options: json["options"],
      answer: json["answer"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "question": question,
        "answer": answer,
        "options": options,
        "createAt": DateTime.now().toString(),
        // "createAt": DateTime.now().toString(),
      };
}
