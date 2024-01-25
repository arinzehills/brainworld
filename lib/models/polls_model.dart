import 'dart:convert';

import 'dart:io';

import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';

PollsModel chatModelFromJson(String str) =>
    PollsModel.fromJson(json.decode(str));

String chatModelToJson(PollsModel data) => json.encode(data.toJson());

class Option {
  Map<String, dynamic> option; //option given by the poll creator
  List votes;
  Option({
    required this.option,
    required this.votes,
  });
  factory Option.fromJson(Map<String, dynamic> json) =>
      Option(option: json['option'], votes: json['votes']);
}

class PollsModel {
  PollsModel({
    this.id,
    required this.user_id, //id of the person who made the post or has the book
    this.question,
    required this.options,
    required this.voteIds,
    this.totalVotes,
    this.votePercentage,
    this.createAt,
  });

  String? id;
  String user_id; //this is the user that post the poll
  String? question; //this is the user placing order
  List<Option> options;
  List voteIds;
  String? totalVotes;
  String? createAt;
  Map? votePercentage;
  convertToOption(jsonOption) {
    if (jsonOption != null) {
      options = <Option>[];
      jsonOption.forEach((v) {
        options.add(new Option.fromJson(v));
        // print('options');
        // print(v);
      });
    }
  }

  factory PollsModel.fromJson(Map<String, dynamic> json) {
    List<Option> optionsArr = [];
    // print("json['options']");
    // print(json['options']);
    json['options'].forEach((option) {
      optionsArr.add(new Option.fromJson(option));
      // print('v');
      // print(option);
    });
    return PollsModel(
      id: json["_id"],
      user_id: json["user_id"],
      question: json["question"],
      votePercentage: json["votePercentage"],
      options: optionsArr,
      totalVotes: json["totalVotes"].toString(),
      voteIds: json["voteIds"],
      createAt: MyDateFormatter.dateFormatter(
        datetime:
            DateTime.parse(json['createAt'] ?? '2022-11-02 19:10:31.998691'),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": user_id,
        "question": question,
        "options": options,
        "voteIds": voteIds,
        "createAt": DateTime.now().toString(),
      };
}
