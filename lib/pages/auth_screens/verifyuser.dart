import 'dart:async';

import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class VerifyUser extends StatelessWidget {
  final String user_id;
  final String email;
  const VerifyUser({
    Key? key,
    required this.user_id,
    required this.email,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 48.0, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(IconlyBold.arrow_left),
                    color: myblueGradientTransparent[0],
                  ),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 19.0, horizontal: 15),
                    child: Text(
                      'Please enter the 4-digit code sent to you at ${email}',
                      // style: TextStyle(color: myblie),
                    ),
                  ),
                ],
              ),
            ),
            PinCodeLogin(
              // onMpinLogin: widget.onMpinLogin,
              user_id: user_id,
              email: email,
            ),
          ],
        ),
      ),
    );
  }
}

class PinCodeLogin extends StatefulWidget {
  final Function(bool)? onMpinLogin;
  final String user_id;
  final String email;
  const PinCodeLogin(
      {super.key,
      this.onMpinLogin,
      required this.user_id,
      required this.email});

  @override
  _PinCodeLoginState createState() => _PinCodeLoginState();
}

class _PinCodeLoginState extends State<PinCodeLogin> {
  String _pinCode = '';
  final int _pinLength = 4;
  bool showTimer = false;
  bool _timerRunning = false, isLoading = false;

  String error = '';

  @override
  void initState() {
    _startTimer(seconds: 20);
    super.initState();
  }

  void _addPinCode(String digit) {
    setState(() {
      if (_pinCode.length < _pinLength) {
        _pinCode += digit;
      }
      if (_pinCode.length == _pinLength) {
        _submitPinCode();
      }
    });
  }

  void _removePinCode() {
    setState(() {
      if (_pinCode.length > 0) {
        _pinCode = _pinCode.substring(0, _pinCode.length - 1);
      }
    });
  }

  void _submitPinCode() async {
    print('Submitting PIN code $_pinCode');
    setState(() => isLoading = true);
    _startTimer();
    var res = await AuthService().verifyUser(widget.user_id, _pinCode);
    setState(() => {_pinCode = '', isLoading = false});
    if (res['success']) {
      Navigator.pop(context);
      snackBar(BottomNavigation(), context, 'Account verified successfully');
    } else {
      setState(() => error = res['message']);
    }
  }

  onStartTimer(startCallback) {
    startCallback();
  }

  @override
  void dispose() {
    if (_timerRunning) {
      _timer.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_pinLength, (index) {
            String digit = _pinCode.length > index ? _pinCode[index] : '';
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  color: digit.isEmpty
                      ? Color.fromARGB(214, 201, 211, 255)
                      : myblueGradientTransparent[0],
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Center(
                  child: Text(
                    digit,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        Constants.topMargin(2),
        showTimer ? buildMessageTimer() : Container(),
        Constants.topMargin(12),
        error.isNotEmpty ? Constants.errorText(error) : SizedBox(),
        SizedBox(height: 16.0),
        MyButton(
          gradientColors: myOrangeGradientTransparent,
          pressed: () =>
              _pinCode.length == _pinLength ? _submitPinCode() : null,
          placeHolder: '',
          child: isLoading ? Text('Verifying Please Wait...') : Text('Submit'),
        ),
        SizedBox(height: 16.0),
        Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
            Color.fromARGB(35, 34, 86, 255),
            Color.fromARGB(65, 20, 118, 255)
          ])),
          padding: EdgeInsets.all(30),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNumberButton('1'),
                  _buildNumberButton('2'),
                  _buildNumberButton('3'),
                ],
              ),
              SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNumberButton('4'),
                  _buildNumberButton('5'),
                  _buildNumberButton('6'),
                ],
              ),
              SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNumberButton('7'),
                  _buildNumberButton('8'),
                  _buildNumberButton('9'),
                ],
              ),
              SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(width: 64.0),
                  _buildNumberButton('0'),
                  IconButton(
                    icon: Icon(
                      Icons.backspace,
                      color: myblueGradientTransparent[0],
                    ),
                    onPressed: _removePinCode,
                  ),
                ],
              ),
            ],
          ),
        ),
        Image.asset(
          'assets/images/brainworld-logo.png',
          height: 75,
          width: 75,
        )
      ],
    );
  }

  Widget _buildNumberButton(String digit) {
    return GestureDetector(
      child: Container(
        // padding: EdgeInsets.all(20),
        width: 85,
        height: 45,
        decoration: BoxDecoration(
            gradient: LinearGradient(colors: myblueGradientTransparent),
            // color: white,
            borderRadius: BorderRadius.circular(10)),
        child: Center(
          child: Text(
            digit,
            style: TextStyle(fontSize: 22, color: white),
          ),
        ),
      ),
      onTap: () => _addPinCode(digit),
    );
  }

  int _secondsRemaining = 0;
  late Timer _timer;

  void _startTimer({seconds}) {
    int totalSeconds = seconds ?? 10;
    setState(() {
      _secondsRemaining = totalSeconds;
      _timerRunning = true;
      showTimer = true;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        _timer.cancel();
        setState(() {
          _timerRunning = false;
        });
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  buildMessageTimer() {
    return Container(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              _timerRunning
                  ? 'Resend Code in $_secondsRemaining secs'
                  : 'Code can be resent now',
              style: TextStyle(fontSize: 15.0, color: Colors.grey),
            ),
            SizedBox(height: 20),
            _timerRunning
                ? SizedBox()
                : ElevatedButton(
                    onPressed: _timerRunning
                        ? null
                        : () async {
                            _startTimer();
                            var res =
                                await AuthService().resendOTP(widget.email);
                            if (res['success'] == true) {
                              Constants.showSnackbarMessage(
                                  res['message'] ?? "OTP Sent", context);
                            } else {
                              setState(() => error = res['message'] ??
                                  'An Error occured try again');
                            }
                          },
                    child: Text('Resend Code'),
                  ),
          ],
        ),
      ),
    );
  }
}
