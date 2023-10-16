import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/examinations/take_exams/exams_page.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:get/get.dart';

class ExamWelcome extends StatefulWidget {
  const ExamWelcome({super.key});

  @override
  State<ExamWelcome> createState() => _ExamWelcomeState();
}

class _ExamWelcomeState extends State<ExamWelcome> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String examsID = '';
  String error = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        NormalCurveContainer(
          size: size(context),
          height: size(context).height * 0.26,

          // showDrawer: true,
          gradientColors: myOrangeGradientTransparent,
          container_radius: 90,
          // pagetitle: '2',
          widget: Padding(
            padding: const EdgeInsets.only(top: 50.0),
            child: Center(
              child: Column(
                children: [
                  ImageIcon(
                    AssetImage('assets/images/uploads_blue.png'),
                    size: 46,
                    color: Colors.white,
                  ),
                  Text(
                    'Join an Exam',
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                ],
              ),
            ),
          ),
        ),
        Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.all(18.0)
                  .copyWith(top: size(context).height * 0.25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyTextField(
                    hintText: 'Enter your email',
                    // autovalidate: autovalidate,
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (val) {
                      if (mounted) {
                        setState(() => email = val);
                      }
                    },
                    onTap: () {},
                    validator: MultiValidator([
                      RequiredValidator(errorText: 'Required'),
                      EmailValidator(errorText: "Enter a Valid Email")
                    ]),
                  ),
                  Constants.topMargin(30),
                  MyTextField(
                    hintText: 'Enter Exam ID',
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (val) {
                      if (mounted) {
                        setState(() => examsID = val);
                      }
                    },
                    validator: MultiValidator([
                      RequiredValidator(errorText: 'Required'),
                    ]),
                  ),
                  Constants.topMargin(30),
                  MyButton(
                    placeHolder: 'Start',
                    isGradientButton: true,
                    // isOval: true,
                    gradientColors: myOrangeGradientTransparent,
                    widthRatio: 0.45,
                    pressed: () async {
                      // if (_formKey.currentState!.validate()) {
                      Get.to(ExamsPage());
                      // Constants.showLoader(context);
                      // var response =
                      //     await ExamsService().startExam(email, examsID);
                      // // print(response['success']);
                      // if (response['success'] == true) {
                      //   Navigator.pop(context);
                      //   snackBar(BottomNavigation(), context,
                      //       'Started Exams Successfully');
                      // } else {
                      //   Navigator.pop(context);

                      //   setState(() => error = response['message']);
                      // }
                      // }
                    },
                  ),
                ],
              ),
            ))
      ]),
    );
  }
}
