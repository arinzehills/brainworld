import 'package:brainworld/models/examquestion_model.dart';
import 'package:flutter/material.dart';

class ExamsProvider with ChangeNotifier {
  List<ExamQuestionModel> _questions = [];

  List<ExamQuestionModel> get questions => _questions;

  void loadQuestions(List<ExamQuestionModel> questions) {
    _questions = questions;
    notifyListeners();
  }

  addSelectedOption(option) {}
}
