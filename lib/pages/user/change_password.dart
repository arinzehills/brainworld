import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ChangePassword extends StatefulWidget {
  @override
  State<ChangePassword> createState() => ChangePasswordState();
}

class ChangePasswordState extends State<ChangePassword> {
  String oldpassword = '', newpassword = '', cnewpassword = '', error = '';
  final _formKey = GlobalKey<FormState>();
  bool _isVisible = false, loading = false;

  _togglePasswordVisibilty() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MyAppMenuBar(
          title: 'Change Password',
          isBackButton: true,
          showRightIcons: false,
        ),
        body: Container(
          padding: EdgeInsets.all(12),
          child: Form(
            key: _formKey,
            child: ListView(
                //  mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Constants.topMargin(10),
                  Constants.myText("Old Password", type: "Normal"),
                  Constants.topMargin(5),
                  MyTextField(
                    obscureText: !_isVisible,
                    keyboardType: TextInputType.multiline,
                    hintText: "Enter Old Password",
                    onChanged: (val) => setState(() => oldpassword = val),
                    validator: (val) =>
                        val!.isEmpty ? 'Enter old password' : null,
                    suffixIconButton: InkWell(
                      child: _isVisible
                          ? Icon(
                              Icons.visibility_off,
                              color: myhomepageLightBlue,
                            )
                          : Icon(
                              Icons.visibility,
                              color: Colors.grey,
                            ),
                      onTap: () {
                        _togglePasswordVisibilty();
                      },
                    ),
                  ),
                  Constants.topMargin(10),
                  Constants.myText("New Password", type: 'Normal'),
                  Constants.topMargin(5),
                  MyTextField(
                    obscureText: !_isVisible,
                    validator: (val) =>
                        val!.isEmpty ? 'Enter new password' : null,

                    keyboardType: TextInputType.multiline,
                    autovalidate: true,
                    hintText: "Enter New Password",
                    onChanged: (val) => setState(() => newpassword = val),
                    // suffixIconButton:
                  ),
                  Constants.topMargin(10),
                  Constants.myText("Confirm Password", type: 'Normal'),
                  Constants.topMargin(5),
                  MyTextField(
                    obscureText: !_isVisible,
                    keyboardType: TextInputType.multiline,
                    hintText: "Confirm New Password",
                    validator: (val) =>
                        val != newpassword ? 'Password must match' : null,
                    onChanged: (val) => setState(() => cnewpassword = val),
                  ),
                  Constants.topMargin(10),
                  Constants.myText(error, color: danger),
                  Constants.topMargin(10),
                  MyButton(
                    placeHolder: 'Update Now',
                    height: 50,
                    loadingState: loading,
                    gradientColors: myOrangeGradientTransparent,
                    pressed: () async {
                      if (_formKey.currentState!.validate()) {
                        setState(() => loading = true);
                        var response = await AuthService()
                            .changePassword(oldpassword, newpassword);
                        // print(response['success']);
                        if (response['success'] == true) {
                          setState(() => {});
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              backgroundColor: myhomepageBlue,
                              content: Text('Password Changed Successfully')));
                          setState(() => {
                                loading = false,
                                _formKey.currentState!.reset()
                              });
                        } else {
                          setState(() => loading = false);
                          setState(() => error = response['message']);
                        }
                      }
                    },
                  )
                ]),
          ),
        ));
  }
}
