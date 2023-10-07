import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:brainworld/pages/laboratory/list/lab_test_intro.dart';
import 'dart:math';

class LabPageViewWidget extends StatefulWidget {
  final simulationComponent;
  final Widget introText;
  final String? introImage;
  final String pageTitle;
  const LabPageViewWidget({
    super.key,
    required this.simulationComponent,
    this.introImage,
    required this.pageTitle,
    required this.introText,
  });

  @override
  _LabPageViewWidgetState createState() => _LabPageViewWidgetState();
}

class _LabPageViewWidgetState extends State<LabPageViewWidget>
    with TickerProviderStateMixin {
  double angle = pi / 4; // Initial angle in radians
  double angularVelocity = 0.0;
  double damping = 0.98; // Damping factor for energy loss
  late PageController _pageController;
  late AnimationController controller;
  late SpringSimulation simulation;
  bool hasReachedEnd = false;
  bool hasReachedFirst = true;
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
    print('hasReachedEnd');
    print(hasReachedEnd);
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('Pendulum Simulation'),
      // ),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              print(index);
              if (index == 1) {
                setState(() => {hasReachedEnd = true, hasReachedFirst = false});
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
            children: [
              LabTestIntro(
                title: widget.pageTitle ?? ' Simulation Title',
                labExplanationWidget: widget.introText,
                introImage: widget.introImage,
              ),
              // secondelement goes here for the second page
              widget.simulationComponent
            ],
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
}
