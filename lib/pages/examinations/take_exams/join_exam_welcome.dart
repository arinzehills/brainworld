import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/components/no_items_widget.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/exam_model.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:brainworld/pages/examinations/take_exams/exams_page.dart';
import 'package:brainworld/services/exams_service.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:get/get.dart';

class JoinExamWelcome extends StatefulWidget {
  const JoinExamWelcome({super.key});

  @override
  State<JoinExamWelcome> createState() => _JoinExamWelcomeState();
}

class _JoinExamWelcomeState extends State<JoinExamWelcome> {
  final _formKey = GlobalKey<FormState>();

  String error = '';
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        NormalCurveContainer(
          size: size(context),
          height: size(context).height * 0.26,
          imageUrl: 'assets/svg/arrowback.svg',
          showDrawer: true,
          gradientColors: myOrangeGradientTransparent,
          container_radius: 90,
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
        Expanded(
          child: FutureBuilder<List<ExamModel>>(
              future: ExamsService().getUserExam(context),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Loading(
                    message: "Fetching user's exams",
                  );
                } else if (!snapshot.hasData) {
                  return Text('No data available,error!!!');
                } else if (snapshot.data!.length == 0) {
                  return NoItemsWidget(message: 'No exams for you yet');
                } else {
                  return ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        ExamModel exam = snapshot.data![index];

                        return GestureDetector(
                          onTap: () {
                            MyNavigate.navigatejustpush(
                                ExamsPage(exam: exam), context);
                          },
                          child: Container(
                            // height: 70,
                            padding: EdgeInsets.symmetric(
                                vertical: 3, horizontal: 20),
                            margin: EdgeInsets.symmetric(
                                vertical: 13, horizontal: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                gradient: LinearGradient(
                                    colors: mysocialblueGradient,
                                    begin: Alignment.topCenter)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  children: [
                                    Text(exam.title),
                                    Text('Duration:' +
                                        exam.duration.toString() +
                                        'min'),
                                  ],
                                ),
                                IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.navigate_next_outlined))
                              ],
                            ),
                          ),
                        );
                      });
                }
              }),
        )
      ]),
    );
  }
}
