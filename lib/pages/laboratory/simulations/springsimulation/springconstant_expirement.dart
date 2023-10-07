import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:brainworld/pages/laboratory/simulations/springsimulation/my_spring_simulation.dart';
import 'package:flutter/material.dart';
import 'package:brainworld/pages/laboratory/components/lab_pageview_widget.dart';

class SpringConstantExperiment extends StatefulWidget {
  const SpringConstantExperiment({super.key});

  @override
  State<SpringConstantExperiment> createState() =>
      _SpringConstantExperimentState();
}

class _SpringConstantExperimentState extends State<SpringConstantExperiment> {
  Widget introText() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            'Hooke’s Law Verification',
            style: TextStyle(fontSize: 20),
            gradient: LinearGradient(colors: myblueGradientTransparent),
          ),
          Constants.topMargin(15),
          Constants.myText(
              'According to Hooke’s law, the force required to compress or extend a spring is proportional to the length stretched. When spring is pulled, Newton’s Third Law of Motion states that it returns with a restoring force. This restoring force follows Hooke’s Law, which relates spring force to constant spring force.'),
          Constants.topMargin(15),
          // Image.asset(
          //   'assets/images/simplependulum.png',
          //   // width: double.maxFinite,
          //   // fit: BoxFit.cover,
          // ),
          CachedNetworkImage(
            imageUrl:
                "https://brainworldinc.com/mobileimages/springconstant.jpeg",
          ),
          Constants.topMargin(15),

          Container(
            constraints: BoxConstraints(minHeight: 140),
            color: myhomepageLightBlue.withOpacity(0.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Constants.myText(
                    "Spring Force = -(Spring Constant) × (Displacement)",
                    italize: true,
                    type: 'Small'),
                Constants.topMargin(15),
                Center(child: Constants.myText('F = -KX', type: 'Medium')),
                Constants.myText('Where:', type: 'Medium'),
                Constants.myText(
                  'F: The restoring force of the spring, directed towards equilibrium.',
                ),
                Constants.myText(
                  'K: The spring constant in N.m-1.',
                ),
                Constants.myText(
                  'X: The spring’s displacement from its equilibrium position.',
                ),
              ],
            ),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return LabPageViewWidget(
      introText: introText(),
      pageTitle: 'Spring Constant Simulation',
      simulationComponent: MySpringSimulation(),
    );
  }
}
