import 'package:brainworld/components/exam_timedate_picker.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/examinations/create_exams/add_questions.dart';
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
    with TickerProviderStateMixin {
  double angle = pi / 4; // Initial angle in radians
  double angularVelocity = 0.0;
  double damping = 0.98; // Damping factor for energy loss
  int activeIndex = 0;
  late PageController _pageController;
  late AnimationController controller;
  late SpringSimulation simulation;
  bool hasReachedEnd = false;
  bool hasReachedFirst = true;

  String examsTitle = '';
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    controller = AnimationController.unbounded(
      vsync: this,
      // lowerBound: double.negativeInfinity,
      // upperBound: double.infinity,
    );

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

    controller.animateWith(simulation);

    controller.addListener(() {
      setState(() {
        angularVelocity += controller.velocity * 0.001;
        angularVelocity *= damping;
        angle += angularVelocity;
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                            'Join an Exam',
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
                  Padding(
                    padding: const EdgeInsets.all(8.0).copyWith(bottom: 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Constants.myText('Question Title/Course Title',
                            color: textGreyColor),
                        MyTextField(
                          hintText: 'Enter exam title e.g Use of English Exams',
                          value: examsTitle,
                          validator: (val) => val!.isEmpty ? 'Required' : null,
                          onChanged: (val) => setState(() => examsTitle = val),
                        ),
                        Constants.myText(
                          'Select Date & Time this exams will expire',
                          color: textGreyColor,
                        ),
                        ExamDateTimePicker()
                      ],
                    ),
                  ),
                  // page view second page
                  AddQuestions()
                ],
                onPageChanged: (index) {
                  setState(() {
                    activeIndex = index;
                  });
                  (index);
                  if (index == 1) {
                    setState(
                        () => {hasReachedEnd = true, hasReachedFirst = false});
                  } else if (index == 0) {
                    setState(() => {
                          hasReachedEnd = false,
                          hasReachedFirst = true,
                        });
                  } else {
                    hasReachedFirst = false;
                    hasReachedEnd = false;
                  }
                },
              ),
            ),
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
                      hasReachedFirst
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
                  if (!hasReachedEnd)
                    MyButton(
                      placeHolder: 'Next',
                      fontSize: 15,
                      pressed: () {
                        _pageController.nextPage(
                            duration: Duration(seconds: 1),
                            curve: Curves.bounceInOut);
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
}
