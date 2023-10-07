import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:brainworld/pages/laboratory/lab_home.dart';
import 'package:brainworld/pages/laboratory/lab_type_detail.dart';

// This page shows all the categories/types of practical under a particular course e.g phycis
class LabTypePage extends StatefulWidget {
  final String labType;
  final List tests;
  const LabTypePage({super.key, required this.labType, required this.tests});

  @override
  State<LabTypePage> createState() => _LabTypePageState();
}

class _LabTypePageState extends State<LabTypePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.labType + ' Lab'),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0).copyWith(top: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Experiment Categories',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
            ),
            GridView.count(
                shrinkWrap: true,
                padding: EdgeInsets.all(4),
                childAspectRatio: (1 / .95),
                crossAxisCount: 2,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                physics: NeverScrollableScrollPhysics(),
                children: List.generate(widget.tests.length, (index) {
                  return GestureDetector(
                    onTap: (() => MyNavigate.navigatejustpush(
                        LabTypeDetail(experimentTest: widget.tests[index]),
                        context)),
                    child: Center(
                      child: labItem(
                        title: widget.tests[index]['title'],
                        icon: widget.tests[index]['icon'],
                        // onTapList: widget.tests[index].onTap,
                      ),
                    ),
                  );
                })),
          ],
        ),
      ),
    );
  }
}
