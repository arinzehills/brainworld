import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/exam_model.dart';
import 'package:brainworld/services/exams_service.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ExamsResultsPage extends StatefulWidget {
  ExamsResultsPage({
    super.key,
    required this.exams,
    // required this.correctAnswers,
    // required this.totalQuestions
  });
  final ExamModel exams;
  // final int correctAnswers;
  // final int totalQuestions;
  @override
  State<ExamsResultsPage> createState() => _ExamsResultsPageState();
}

class _ExamsResultsPageState extends State<ExamsResultsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MyAppMenuBar(
            title: 'Your exams result',
            isBackButton: true,
            showRightIcons: false),
        body: FutureBuilder(
            future: ExamsService().getExamResult(widget.exams.id!),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Loading(message: 'Fetching results');
              }
              if (!snapshot.hasData) {
                return Center(child: Text('Error'));
              }

              var correctAnswers = snapshot.data['correctAnswers'];
              var totalQuestions = snapshot.data['totalQuestions'];
              var percentage = (correctAnswers / totalQuestions) % 1 * 100;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: CircularPercentIndicator(
                        radius: size(context).width * 0.4,
                        lineWidth: 17.0,
                        percent: percentage % 1,
                        rotateLinearGradient: true,
                        center: Text(
                          '${percentage.toStringAsFixed(1)}%',
                          style: TextStyle(
                              fontSize: 23, fontWeight: FontWeight.bold),
                        ),
                        // progressColor: Colors.transparent,
                        linearGradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: myOrangeGradientTransparent,
                        ),
                      ),
                    ),
                    Constants.myText('Your Score', type: 'Medium'),
                    Constants.myText('${correctAnswers}/${totalQuestions}',
                        type: 'Small')
                  ],
                ),
              );
            }));
  }
}
