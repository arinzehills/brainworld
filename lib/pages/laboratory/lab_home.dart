import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/myslider.dart';
import 'package:brainworld/components/utilities_widgets/my_margins.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/pages/laboratory/lab_type_page.dart';
import 'package:brainworld/pages/laboratory/list/experiment_list.dart';
import 'package:flutter/material.dart';

class LabHome extends StatefulWidget {
  const LabHome({Key? key}) : super(key: key);

  @override
  State<LabHome> createState() => _LabHomeState();
}

class _LabHomeState extends State<LabHome> {
  @override
  void initState() {
    super.initState();
  }

  var physicsTest = [
    {
      'title': 'Force & Energy',
      'icon': Icons.flash_on_rounded,
      "experimentList": forceEnergy
    },
    {
      'title': 'Electricity & Magnetism',
      'icon': Icons.auto_awesome_mosaic_rounded,
      "experimentList": electricityMagnetism
    },
    {
      'title': 'Waves',
      'icon': Icons.signal_cellular_alt_rounded,
      "experimentList": wavesExperimentsList
    },
    {
      'title': 'Heat & Temperature:',
      'icon': Icons.whatshot_rounded,
      "experimentList": heatTemperature
    },
    {
      'title': 'Motion',
      'icon': Icons.directions_run_rounded,
      "experimentList": motionExperimentsList
    },
  ];
  var chemTest = [
    {
      'title': 'Chemical Reactions',
      'icon': Icons.receipt_long,
      "experimentList": chemicalReactions
    },
    {
      'title': 'States of Matter',
      'icon': Icons.bubble_chart,
      "experimentList": statesofMatter
    },
    {
      'title': 'Atomic Structure:',
      'icon': Icons.scatter_plot,
      "experimentList": atomicStructure
    },
    {
      'title': 'Chemical Bonding',
      'icon': Icons.link,
      "experimentList": chemicalBonding
    },
    {
      'title': 'Acids And Bases',
      'icon': Icons.thermostat,
      "experimentList": acidsBases
    },
  ];
  var bioTest = [
    {
      'title': 'Cell Biology',
      'icon': Icons.density_large,
      "experimentList": cellBiology
    },
    {'title': 'Genetics', 'icon': Icons.eco, "experimentList": genetics},
    {
      'title': 'Anatomy & Physiology',
      'icon': Icons.accessibility_new,
      "experimentList": anatomyPhysiology
    },
    {'title': 'Botany', 'icon': Icons.grass, "experimentList": botany},
    {'title': 'Zoology:', 'icon': Icons.pets, "experimentList": zoology},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: MyAppMenuBar(title: 'Laboratory'),
      body:
          // userInfoData.lab == true
          //     ? NothingYetWidget(
          //         pageTitle: 'START LAB PRACTICE',
          //         pageHeader: "Lab Test Taken",
          //         pageContentText:
          //             'This is a virtual lab built for you to practice and'
          //             ' implement your tests and class activity'
          //             'You have\n not started any laboratory test here it',
          //       )
          //     :

          SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MySlider(),
            MyMargins.topMargin(30),
            // MyMargins.topMargin(30),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Labs',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 23),
                  ),
                  MyMargins.rightMargin(20),
                  Row(
                    children: [
                      labItem(
                          title: 'Physics',
                          icon: Icons.biotech,
                          onTap: () => MyNavigate.navigatejustpush(
                              LabTypePage(
                                labType: 'Physics',
                                tests: physicsTest,
                              ),
                              context)),
                      MyMargins.rightMargin(20),
                      labItem(
                          title: 'Chemistry',
                          gradient: myblueGradientTransparent,
                          onTap: () => MyNavigate.navigatejustpush(
                              LabTypePage(
                                labType: 'Chemistry',
                                tests: chemTest,
                              ),
                              context)),
                      MyMargins.rightMargin(20),
                      labItem(
                          title: 'Biology',
                          icon: Icons.local_florist,
                          onTap: () => MyNavigate.navigatejustpush(
                              LabTypePage(
                                labType: 'Biology',
                                tests: bioTest,
                              ),
                              context)),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget labItem({title, gradient, icon, onTap}) => Column(
      // crossAxisAlignment: WrapCrossAlignment.start,
      // runAlignment: WrapAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
              // padding: EdgeInsets.all(10),
              height: 100,
              width: 100,
              margin: EdgeInsets.symmetric(vertical: 20),
              padding: EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient ?? myblueGradient),
                  borderRadius: BorderRadius.circular(15)),
              child: Icon(
                icon ?? Icons.science,
                size: 48,
                color: Colors.white,
              )),
        ),
        Text(
          title ?? 'data',
          textAlign: TextAlign.center,
          overflow: TextOverflow.clip,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
