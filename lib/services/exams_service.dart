import 'dart:convert';
import 'dart:math';

import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/exam_model.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class ExamsService {
  Future startExam(email, examsID) async {
    var random = Random();
    String examID = (random.nextInt(10000000) + 10000000).toString();
  }

  Future uploadExam(context, ExamModel exam) async {
    Response res =
        await AuthService().postData(exam.toJson(), 'exams/uploadExams');
    print('res.body');
    print(res.body);
    var resJson = json.decode(res.body);
    // Navigator.pop(context);
    return resJson;
  }

  Future<List<ExamModel>> getUserExam(
    context,
  ) async {
    var user = await AuthService().getuserFromStorage();

    Response res = await AuthService()
        .postData({'email': user!.email}, 'exams/getAllUserExams');
    var resJson = json.decode(res.body);
    List<ExamModel> listOfExams = [];
    // ExamModel.fromJson(resJson['userExams'][0]);
    var tese = ExamModel.fromJson(resJson['userExams'][0]);

    for (var exam in resJson['userExams']) {
      try {
        listOfExams.add(ExamModel.fromJson(exam));
      } catch (e) {
        print('funcee error');
        print(e);
      }
      //   // print(exams);
    }
    // print(listOfQuestions);
    // Navigator.pop(context);
    return listOfExams;
  }
}
