import 'dart:convert';
import 'dart:io';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/isnewuser_data_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:brainworld/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends ChangeNotifier {
  User? _user;

  User? get user => _user;

  AuthService() {
    // Initialize AuthService by loading user from local storage
    init();
  }
  Future<void> init() async {
    _user = await getuserFromStorage();
    notifyListeners();
  }

  final liverurl = '$generalUrl/';
  postData(data, apiUrl) async {
    // print('general' + generalUrl);
    print('dataup' + data.toString());
    var fullUrl = liverurl + apiUrl;
    print(fullUrl);
    try {
      return await http.post(
        Uri.parse(fullUrl),
        body: jsonEncode(data),
        headers: _setHeader(),
      );
    } catch (e) {
      print(e.toString());
    }
  }

  Future register(fullname, email, password) async {
    var data = {
      'full_name': fullname,
      'email': email,
      'password': password,
    };
    var response = await AuthService().postData(data, 'register');
    return setUserToStorage(response, true);
  }

  Future verifyUser(user_id, otp) async {
    var data = {'user_id': user_id, 'otp': otp};
    var response = await AuthService().postData(data, 'verifyUser');
    return setUserToStorage(response, true);
  }

  Future resendOTP(email) async {
    var response =
        await AuthService().postData({'email': email}, 'resendVerificationOTP');
    var body = json.decode(response.body);
    return body;
  }

  Future login(email, password) async {
    var data = {
      'email': email,
      'password': password,
    };
    var response = await AuthService().postData(data, 'login');
    print(response.body);

    return setUserToStorage(response, true);
  }

  Future forgotPassword(email) async {
    var data = {
      'email': email,
    };
    var response = await AuthService().postData(data, 'forgetPassword');
    // print(response.body.toString());
    var body = json.decode(response.body);
    return body;
  }

  Future changePassword(oldpassword, newpassword) async {
    var user = await AuthService().getuserFromStorage();
    var data = {
      'old_password': oldpassword,
      'new_password': newpassword,
    };
    var response = await AuthService()
        .postData(data, 'changePassword?token=' + user!.token!);
    // print(response.body.toString());
    var body = json.decode(response.body);
    return body;
  }

  logout() async {
    var response = {"success": true, "message": "success achived"};
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    localStorage.remove('user');
    _user = null;
    notifyListeners();
    return response;
  }

  updateUser({required Map<String, String> dataToupdate}) async {
    var response = await AuthService().postData(dataToupdate, 'updateUser');
    print('dataToupdate body');

    print(response.body);
    return setUserToStorage(response, false);
  }

  Future updateProfilePicture(File profilePic) async {
    // MyNavigate.navigatepushuntil(Login(), context);
    var user = await AuthService().getuserFromStorage();
    var request = http.MultipartRequest(
        'POST', Uri.parse('$generalUrl/updateProfilePicture'));
    var filemultipart = await http.MultipartFile.fromPath(
      'image',
      profilePic.path,
    );
    request.headers['x-access-token'] = user!.token!;
    request.files.add(filemultipart);
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    // print(response.body);
    return setUserToStorage(response, false);
  }

  Future<User?> getAUser(userId) async {
    if (userId == '') {
      return null;
    }
    var user = await AuthService().getuserFromStorage();
    var data = {'token': user!.token, 'user_id': userId};
    var response = await AuthService().postData(data, 'getAUser');

    print('response.bod');
    print(response.body);
    var responseData = json.decode(response.body);
    var postMap = responseData['_id'];
    var userFromNetWork = User.fromJson(responseData['user']);
    // postsController.allPost.add(books.fromJson(data));
    return userFromNetWork;
  }

  isNewUser({user, IsNewUserModel? userModel}) {
    return userModel != null
        ? userModel.toJson()
        : IsNewUserModel(
                id: user['_id'],
                username: user['full_name'],
                newlyRegistered: true,
                bookLib: true,
                lab: true,
                library: true,
                classRoom: true,
                chat: true,
                regAt: 'regAt')
            .toJson();
  }

  static void setIsNewUser(userModel) async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    localStorage.setString('isNewUserData',
        json.encode(AuthService().isNewUser(userModel: userModel)));
  }

  setUserToStorage(response, bool newUser) async {
    var body = json.decode(response.body);
    print('body');
    print(body);
    if (body['success'] == true) {
      SharedPreferences localStorage = await SharedPreferences.getInstance();
      await localStorage.setString('user', json.encode(body['user']));
      if (newUser == true) {
        localStorage.setString(
            'isNewUserData', json.encode(isNewUser(user: body['user'])));
      }

      return {
        "success": true,
        "message": body['message'],
        "user": body['user']
        // "isNewUserJson":
      };
    } else {
      return {"success": false, "message": body['message']};
    }
  }

  Future<IsNewUserModel> getIsNewuserFromStorage() async {
    //provider will use this one
    SharedPreferences localStorage = await SharedPreferences.getInstance();

    var userString = localStorage.getString('isNewUserData');
    // print(userJson);
    var userJson = json.decode(userString!);
    // print(user['_id']);
    // User user = json.decode(userJson!);
    IsNewUserModel userData = IsNewUserModel.fromJson(userJson);
    return userData;
  }

  Future<User?> getuserFromStorage() async {
    //provider will use this one
    SharedPreferences localStorage = await SharedPreferences.getInstance();

    var userString = localStorage.getString('user');
    if (userString == null) {
      return null;
    } else {
      var userJson = json.decode(userString);
      User user = User.fromJson(userJson);

      var userHere = User.fromJson(userJson);
      print(userHere.email);
      _user = userHere;
      print(_user!.email);
      notifyListeners();
      return user;
    }
  }

  _setHeader() => <String, String>{
        'Content-Type': 'application/json;charSet=UTF-8',
        // 'Accept': 'application/json'
        // 'x-access-token': token
      };
}
