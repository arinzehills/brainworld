import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:brainworld/pages/laboratory/components/lab_pageview_widget.dart';
import 'package:brainworld/pages/laboratory/simulations/pendulumsimulation/pendulum_simulation.dart';
import 'package:flutter/material.dart';

class PendulumExperiment extends StatelessWidget {
  const PendulumExperiment({super.key});
  Widget introText() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            'Simple Harmonic Motion',
            style: TextStyle(fontSize: 20),
            gradient: LinearGradient(colors: myblueGradientTransparent),
          ),
          Constants.topMargin(15),
          Constants.myText(
              'Simple harmonic motion, or SHM, is a fascinating type of motion. It is commonly used in the oscillatory motion of objects. SHM is commonly found in springs.'),
          Constants.topMargin(15),
          // Image.asset(
          //   'assets/images/simplependulum.png',
          //   // width: double.maxFinite,
          //   // fit: BoxFit.cover,
          // ),
          CachedNetworkImage(
            imageUrl:
                "https://brainworldinc.com/mobileimages/simplependulum.png",
          ),
          Constants.topMargin(15),

          Constants.myText(
              "conversation energy in the context of a simple pendulum refers to the conservation of mechanical energy as the pendulum swings. The total energy, which includes potential energy (due to height) and kinetic energy (due to motion), remains constant throughout the pendulum's oscillation, assuming there is no external energy loss due to factors like air resistance or friction."),
          Constants.myText('1. At the Highest Point (Maximum Displacement):',
              type: 'Medium'),
          Constants.myText(
              'Formula for P.E. at maximum height: P.E. = m * g * h, where: m is the mass of the pendulum bob. g is the acceleration due to gravity.,h is the height above the lowest point (maximum displacement).'),
          Constants.myText(
              'The pendulum reaches its highest point when it momentarily stops before changing direction. At this point, all energy is in potential energy (P.E.)',
              type: 'Medium'),
          Constants.myText('2. At the Lowest Point (Maximum Speed):',
              type: 'Medium'),
          Constants.myText(
            'The pendulum reaches its lowest point when it has the highest velocity.',
          ),
          Constants.myText(
            'At this point, all energy is in kinetic energy (K.E.).',
          ),
          Constants.myText(
            'Formula for K.E. at the lowest point: K.E. = (1/2) * m * v^2, where:',
          ),
          Constants.myText(
            '---  m is the mass of the pendulum bob',
          ),
          Constants.myText(
            '---  v is the velocity of the bob',
          ),
          Constants.myText(
              '3. During the Swing (Between Highest and Lowest Points):',
              type: 'Medium'),
          Constants.myText(
            'At any point during the swing, the total mechanical energy (P.E. + K.E.) remains constant.',
          ),
          Constants.myText(
            'The formula for total mechanical energy (E) is: E = P.E. + K.E',
          ),
          Constants.myText('Conclusion', type: 'Medium'),
          Constants.myText(
            'The total mechanical energy of the pendulum remains constant if there are no energy losses due to external factors like air resistance.',
          ),
          Constants.myText(
            'The sum of P.E. and K.E. at any point is constant: P.E. + K.E. = constant.',
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return LabPageViewWidget(
      introText: introText(),
      pageTitle: 'Simple Pendulum Practical',
      simulationComponent: PendulumSimulation(),
    );
  }
}
