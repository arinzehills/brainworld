import 'dart:convert';

import 'dart:io';

import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';
import 'package:brainworld/models/examquestion_model.dart';

class ExamModel {
  String? id;
  String user_id; //this is the user that created the question
  // String user_id; //examsID
  String title; //this is the exam id placing order
  List<ExamQuestionModel> listOfQuestions; //this are the questions in the exam
  List participants;
  int duration;
  String? createAt;
  DateTime? expiresAt;
  ExamModel({
    this.id,
    required this.user_id,
    required this.title,
    required this.listOfQuestions,
    required this.participants,
    required this.duration,
    this.createAt,
    this.expiresAt,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) {
    List<ExamQuestionModel> listOfQuestions = [];
    json['listOfQuestions'].forEach((option) {
      listOfQuestions.add(new ExamQuestionModel.fromJson(option));
      // print('v');
      // print(option);
    });
    return ExamModel(
      id: json["_id"],
      user_id: json['user_id'],
      title: json['title'],
      listOfQuestions: listOfQuestions,
      participants: json['participants'],
      duration: 12,
      createAt: MyDateFormatter.dateFormatter(
        datetime:
            DateTime.parse(json['createAt'] ?? '2022-11-02 19:10:31.998691'),
      ),
      // expiresAt: MyDateFormatter.dateFormatter(
      //     json['expiresAt'] ?? '2022-11-02 19:10:31.998691'),
    );
  }

  Map<String, dynamic> toJson() => {
        "user_id": user_id,
        "title": title,
        "listOfQuestions": listOfQuestions,
        "participants": participants,
        'duration': duration,
        'expiresAt': MyDateFormatter.convertToTimestamp(expiresAt!)
        // "createAt": DateTime.now().toString(),
        // "createAt": DateTime.now().toString(),
      };
}
