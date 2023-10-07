import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/laboratory/simulations/acidbasesimulation/acidbase_titration.dart';
import 'package:brainworld/pages/laboratory/simulations/dopplersimulation/doppler_simulation.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:brainworld/pages/laboratory/components/lab_pageview_widget.dart';
import 'package:brainworld/pages/laboratory/simulations/pendulumsimulation/pendulum_simulation.dart';
import 'package:flutter/material.dart';

class DopplerExperiment extends StatelessWidget {
  const DopplerExperiment({super.key});
  Widget introText() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            'Dropler Effect of Waves',
            style: TextStyle(fontSize: 20),
            gradient: LinearGradient(colors: myblueGradientTransparent),
          ),
          Constants.topMargin(15),
          Constants.myText(
              'The Doppler Effect is a shift in a frequency of the wave in relation to the observer.'),
          Constants.topMargin(15),
          // Image.asset(
          //   'assets/images/simplependulum.png',
          //   // width: double.maxFinite,
          //   // fit: BoxFit.cover,
          // ),
          CachedNetworkImage(
            imageUrl:
                "https://brainworldinc.com/mobileimages/dopplereffect.webp",
          ),
          Constants.topMargin(15),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return LabPageViewWidget(
      introText: introText(),
      pageTitle: 'Dropler Effect Practical',
      simulationComponent: DopplerSimulation(),
    );
  }
}
