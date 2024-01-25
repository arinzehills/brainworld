import 'package:brainworld/components/exam_timedate_picker.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/exam_model.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:brainworld/pages/examinations/create_exams/add_questions.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/exams_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:brainworld/pages/laboratory/list/lab_test_intro.dart';
import 'dart:math';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CreateExams extends StatefulWidget {
  const CreateExams({
    super.key,
  });

  @override
  _CreateExamsState createState() => _CreateExamsState();
}

class _CreateExamsState extends State<CreateExams>
    with AutomaticKeepAliveClientMixin {
  List<ExamQuestionModel> examsQuestions = <ExamQuestionModel>[];
  double angle = pi / 4; // Initial angle in radians
  double angularVelocity = 0.0;
  double damping = 0.98; // Damping factor for energy loss
  int activeIndex = 0;
  late PageController _pageController;

  late SpringSimulation simulation;
  bool hasReachedEnd = false;
  final _formKey = GlobalKey<FormState>();
  String error = '';
  String responseError = '';
  DateTime _selectedDate = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    DateTime.now().hour,
    DateTime.now().minute,
  );

  String examsTitle = '';
  String examsDuration = '';

  String participantsText = '';

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    simulation = SpringSimulation(
      SpringDescription(
        mass: 1,
        stiffness: 100,
        damping: 0.5,
      ),
      angle, // Starting position
      angle, // Ending position
      0, // Initial velocity
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool canUpload = examsQuestions.isEmpty && hasReachedEnd;

    print('examsQuestions.length');
    print(examsQuestions.isEmpty);
    print(examsQuestions);

    return Scaffold(
      // appBar: AppBar(
      //   title: Text('Pendulum Simulation'),
      // ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                NormalCurveContainer(
                  size: size(context),
                  height: size(context).height * 0.23,
                  // showDrawer: true,
                  gradientColors:
                      hasReachedEnd ? null : myOrangeGradientTransparent,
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
                            'Create Exam',
                            style: TextStyle(color: Colors.white, fontSize: 17),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Align(child: buildIndicator()),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: size(context).height * 0.28),
            child: Center(
              child: PageView(
                controller: _pageController,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  Form(
                    key: _formKey,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0).copyWith(bottom: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Constants.myText('Question Title/Course Title',
                              color: textGreyColor),
                          MyTextField(
                            hintText:
                                'Enter exam title e.g Use of English Exams',
                            value: examsTitle,
                            validator: (val) =>
                                val!.isEmpty ? 'Required' : null,
                            onChanged: (val) =>
                                setState(() => examsTitle = val),
                          ),
                          Constants.myText('Duration (in Min)',
                              color: textGreyColor),
                          MyTextField(
                            hintText: 'Enter duration eg.25min',
                            value: examsDuration,
                            isNumberOnly: true,
                            keyboardType: TextInputType.number,
                            validator: (val) =>
                                val!.isEmpty ? 'Required' : null,
                            onChanged: (val) =>
                                setState(() => examsDuration = val),
                          ),
                          Constants.myText(
                              'Email list of those eligible(seperated by comma please!)',
                              color: textGreyColor),
                          MyTextField(
                            hintText:
                                'E.g example@gmail.com, arinzehill@gmail.com',
                            value: participantsText,
                            keyboardType: TextInputType.emailAddress,
                            validator: (val) =>
                                val!.isEmpty ? 'Required' : null,
                            onChanged: (val) =>
                                setState(() => participantsText = val),
                          ),
                          Constants.myText(
                            'Select Date & Time this exams will expire',
                            color: textGreyColor,
                          ),
                          ExamDateTimePicker(onChangeDate: (val) {
                            setState(() => {
                                  _selectedDate = val,
                                });
                          }),
                          Constants.myText(error, color: Colors.red)
                        ],
                      ),
                    ),
                  ),
                  // page view second page
                  AddQuestions(
                    examsQuestions: examsQuestions,
                    onUpdateList: (val) =>
                        {setState(() => examsQuestions = val)},
                  )
                ],
                onPageChanged: (index) {
                  setState(() {
                    activeIndex = index;
                  });
                  (index);
                  if (index == 1) {
                    setState(() => {
                          hasReachedEnd = true,
                        });
                  } else if (index == 0) {
                    setState(() => {
                          hasReachedEnd = false,
                        });
                  } else {
                    hasReachedEnd = false;
                  }
                },
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Constants.myText(responseError, color: Colors.redAccent),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 18.0, horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyButton(
                    placeHolder: 'Back',
                    fontSize: 15,
                    pressed: () {
                      !hasReachedEnd
                          ? Navigator.pop(context)
                          : _pageController.previousPage(
                              duration: Duration(seconds: 1),
                              curve: Curves.bounceInOut);
                    },
                    height: 32,
                    widthRatio: 0.35,
                    gradientColors: myOrangeGradientTransparent,
                    isGradientButton: true,
                  ),
                  MyButton(
                    disabled: canUpload ? true : false,
                    placeHolder: !hasReachedEnd ? 'Next' : 'Finished',
                    fontSize: 15,
                    // loadingState: ,
                    pressed: () async {
                      DateTime oneHourLater =
                          DateTime.now().add(Duration(hours: 1));
                      if (!hasReachedEnd) {
                        //if is the first page validate this the title..form
                        if (_formKey.currentState!.validate()) {
                          if (!_selectedDate.isAfter(oneHourLater)) {
                            //if is not more than an hour
                            setState(() => {
                                  error =
                                      "Time must be more than an hour later!!!"
                                });
                          } else {
                            setState(() => {error = ""});
                            _pageController.nextPage(
                                duration: Duration(seconds: 1),
                                curve: Curves.bounceInOut);
                          }
                        }
                      } else {
                        List examParticipantsList = getParticapantsByArray();
                        var user = await AuthService().getuserFromStorage();
                        print('int.parse(examsDuration)');
                        print(examsDuration);
                        ExamModel exam = ExamModel(
                            user_id: user!.id,
                            title: examsTitle,
                            duration: int.parse(examsDuration),
                            listOfQuestions: examsQuestions,
                            expiresAt: _selectedDate,
                            participants: examParticipantsList);
                        var res =
                            await ExamsService().uploadExam(context, exam);
                        if (res['success']) {
                          Navigator.pop(context);
                          snackBarWithoutNavigation(context,
                              res['message'] ?? 'Uploaded Successfuly');
                        }
                      }
                      // examsQuestions.length == 0 &&
                      //         hasReachedEnd //if user has filled the field
                      //     ? uploadExams()
                      //     :
                    },
                    height: 32,
                    widthRatio: 0.35,
                    gradientColors: myblueGradientTransparent,
                    isGradientButton: true,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildIndicator() => Padding(
        padding: const EdgeInsets.all(0.0).copyWith(top: 15),
        child: AnimatedSmoothIndicator(
          effect: ExpandingDotsEffect(
              dotWidth: 12,
              dotHeight: 7,
              activeDotColor: Color.fromARGB(255, 255, 164, 115)),
          activeIndex: activeIndex,
          count: 2,
          onDotClicked: (index) {
            // setState(() {
            //   activeIndex = index;
            // });
          },
        ),
      );

  uploadExams() async {}

  List getParticapantsByArray() {
    // Split the input string into a list using commas as separators
    List<String> updatedParticipants = participantsText.split(',');

    // Trim leading and trailing whitespaces in each participant
    updatedParticipants =
        updatedParticipants.map((participant) => participant.trim()).toList();
    return updatedParticipants;
  }
}
