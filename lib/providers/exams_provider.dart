import 'package:brainworld/models/examquestion_model.dart';
import 'package:flutter/material.dart';

class ExamsProvider with ChangeNotifier {
  List<ExamQuestionModel> _questions = [];
  int _questionNumber = 1;
  List<ExamQuestionModel> get questions => _questions;
  int get questionNumber => _questionNumber;

  void updateQuestionNumber(pageIndex) {
    _questionNumber = pageIndex + 1;
    notifyListeners();
  }

  void loadQuestions(List<ExamQuestionModel> questions) {
    _questions = questions;
    notifyListeners();
  }

  addSelectedOption(int index, selectedOption) {
    print('option');
    print(selectedOption);
    print('index' + index.toString());
    _questions[index].selectedAnswer = selectedOption;
    notifyListeners();
  }
}
