import 'dart:math';

class ExamsService {
  Future startExam(email, examsID) async {
    var random = Random();
    String examID = (random.nextInt(10000000) + 10000000).toString();
  }
}
