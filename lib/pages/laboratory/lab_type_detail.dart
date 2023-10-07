import 'package:brainworld/components/utilities_widgets/my_margins.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';

class LabTypeDetail extends StatelessWidget {
  final experimentTest;
  const LabTypeDetail({super.key, required this.experimentTest});
// this widget is to show the various experiments under a lab type e.g force & energy
  @override
  Widget build(BuildContext context) {
    print(experimentTest);
    return Scaffold(
      appBar: AppBar(
        title: Text(experimentTest['title'] + ' Expirements'),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
      ),
      body: ListView.builder(
          itemCount: experimentTest['experimentList'].length,
          itemBuilder: (context, index) {
            var experiment = experimentTest['experimentList'][index];
            return GestureDetector(
              onTap: experiment['lock']
                  ? null
                  : (() => MyNavigate.navigatejustpush(
                      experiment['simulation'], context)),
              child: Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: Container(
                      height: 200,
                      padding: const EdgeInsets.symmetric(
                          vertical: 1, horizontal: 10),
                      margin: EdgeInsets.only(bottom: 10, top: 10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                              colors: mysocialblueGradient,
                              begin: Alignment.topCenter)),
                      child: Column(
                        children: [
                          MyMargins.topMargin(9),
                          Text(
                            experiment['title'],
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Column(
                            children: [
                              Image.asset(
                                experiment['lock']
                                    ? "assets/images/dullbaby.png"
                                    : 'assets/images/physicsexp.png',
                                height: 100,
                              ),
                              Text(
                                experiment['lock'] ? 'Coming Soon' : '',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment(1, 1),
                            child: Icon(
                              experiment['lock']
                                  ? Icons.lock
                                  : Icons.open_in_new,
                              size: 32,
                              color: Colors.amber,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  // Align(
                  //   alignment: Alignment(-1, 0),
                  //   child: ProfileUserWidget(
                  //     userId: '635f29b3ef13b39831cb7c4c',
                  //     isUserSubtitle: true,
                  //     comment: 'course.title',
                  //     subTitle: 'course.postedOn',
                  //   ),
                  // )
                ],
              ),
            );
          }),
    );
  }
}
