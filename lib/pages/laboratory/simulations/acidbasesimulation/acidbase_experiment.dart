import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/laboratory/simulations/acidbasesimulation/acidbase_titration.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:brainworld/pages/laboratory/components/lab_pageview_widget.dart';
import 'package:brainworld/pages/laboratory/simulations/pendulumsimulation/pendulum_simulation.dart';
import 'package:flutter/material.dart';

class AcidBaseExperiment extends StatelessWidget {
  const AcidBaseExperiment({super.key});
  Widget introText() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            'Titration of Base on Acid',
            style: TextStyle(fontSize: 20),
            gradient: LinearGradient(colors: myblueGradientTransparent),
          ),
          Constants.topMargin(15),
          Constants.myText(
              'Titration is an experimental technique that allows us to know the concentration of an unknown acid or base. The method relies on the principle of neutralization of an acid with a base.'),
          Constants.topMargin(15),
          // Image.asset(
          //   'assets/images/simplependulum.png',
          //   // width: double.maxFinite,
          //   // fit: BoxFit.cover,
          // ),
          CachedNetworkImage(
            imageUrl: "https://brainworldinc.com/mobileimages/acidbase.png",
          ),
          Constants.topMargin(15),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return LabPageViewWidget(
      introText: introText(),
      pageTitle: 'Acid/Base Titration Practicals',
      simulationComponent: AcidBaseTitration(),
      introImage: "https://brainworldinc.com/images/mobileimages/labslide2.jpg",
    );
  }
}
