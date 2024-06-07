import 'dart:convert';

import 'package:brainworld/services/auth_service.dart';

class CreatorsService {
  subscribeToCreator({subscribing_to_id}) async {
    var user = await AuthService().getuserFromStorage();
    var res = await AuthService().postData(
        {'user_id': subscribing_to_id, 'subscribers_id': user!.id},
        'creators/subscribeToCreator?token=' + user.token!);
    var resJson = json.decode(res.body);
    return resJson;
  }
}
