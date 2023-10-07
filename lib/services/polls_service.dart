import 'package:brainworld/services/auth_service.dart';

class PollService {
  Future addPoll() async {
    var data = {};
    var response = await AuthService().postData(data, 'register');
  }
}
