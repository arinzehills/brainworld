import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/pages/auth_screens/login.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter_svg/svg.dart';
import 'package:brainworld/constants/consts.dart';

import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:iconly/iconly.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  String email = '', password = '';
  bool stayLoggedIn = false;
  String error = '';
  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  bool emailValid = false;
  @override
  void initState() {
    super.initState();
    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Stack(
          clipBehavior: Clip.antiAlias,
          children: [
            Positioned(
              top: -13,
              right: 0,
              child: SvgPicture.asset(
                'assets/svg/upcurve.svg',
                // height: 320,
              ),
            ),
            Positioned(
              bottom: 0,
              right: -20,
              child: SvgPicture.asset(
                'assets/svg/downcurve.svg',
                width: MediaQuery.of(context).size.width + 20,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 159.0, left: 11),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            Icons.arrow_circle_left,
                            color: Color.fromARGB(115, 255, 123, 123),
                            size: 33,
                          ),
                        ),
                        Text(
                          'Forgot Password',
                          style: TextStyle(
                            fontSize: 30,
                            color: Color.fromARGB(255, 0, 21, 255),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 19.0, horizontal: 15),
                      child: Text(
                        'Enter your email here, a new password will be sent to you if your email is found.',
                        textAlign: TextAlign.center,
                        // style: TextStyle(color: myblie),
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/svg/forgotpassword.svg',
                      height: 137,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                      ),
                      child: MyTextField(
                        validator: MultiValidator([
                          RequiredValidator(errorText: 'Required'),
                          EmailValidator(errorText: "Enter a Valid Email")
                        ]),
                        hintText: 'Enter email',
                        suffixIconButton: Icon(
                          emailValid ? Icons.check : Icons.error,
                          color: emailValid
                              ? Color.fromARGB(255, 83, 231, 88)
                              : Colors.grey,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        autovalidate: false,
                        onChanged: (val) {
                          setState(() => {
                                email = val,
                                emailValid = RegExp(
                                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                    .hasMatch(val)
                              });
                        },
                      ),
                    ),
                    Constants.errorText(error),
                    Constants.topMargin(10),
                    MyButton(
                      placeHolder: 'Reset now',
                      loadingState: loading,
                      isGradientButton: true,
                      isOval: true,
                      gradientColors: myOrangeGradientTransparent,
                      pressed: () async {
                        if (_formKey.currentState!.validate()) {
                          setState(() => loading = true);
                          var response =
                              await AuthService().forgotPassword(email);
                          print(response);
                          setState(() => {loading = false});
                          if (response['success'] == true) {
                            setState(() => {});
                            snackBar(Login(), context,
                                'New password sent to your email');
                          } else {
                            setState(() => loading = false);
                            setState(() => error = response['message']);
                          }
                        }
                      },
                    ),
                    SizedBox(
                      height: 15,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
