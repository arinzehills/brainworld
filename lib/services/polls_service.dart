import 'dart:convert';

import 'package:brainworld/services/auth_service.dart';

class PollService {
  Future addPoll(question, options) async {
    var user = await AuthService().getuserFromStorage();
    var data = {'question': question, 'options': options};
    var response = await AuthService()
        .postData(data, 'polls/addPoll?token=' + user!.token!);
    print(response.body);
    var body = json.decode(response.body);
    return body;
  }
}
