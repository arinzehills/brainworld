import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/mydialogs.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/exam_model.dart';
import 'package:brainworld/pages/examinations/components/questions_card.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:brainworld/pages/examinations/results_page/exams_result_page.dart';
import 'package:brainworld/providers/exams_provider.dart';
import 'package:brainworld/services/exams_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class ExamsPage extends StatefulWidget {
  ExamsPage({super.key, required this.exam});
  final ExamModel exam;
  @override
  State<ExamsPage> createState() => _ExamsPageState();
}

class _ExamsPageState extends State<ExamsPage> {
  late PageController _pageController;
  bool loadingCheck = true;
  bool hasTaken = false;
  // List<ExamQuestionModel> listOfQuestions = [
  //   ExamQuestionModel(question: 'How are u', options: ['Fine ', 'Not Fine']),
  //   ExamQuestionModel(
  //       question: 'Flutter is owned by',
  //       options: ['Facebook ', 'Google', 'Amazon']),
  //   ExamQuestionModel(
  //       question: 'Angular is owned by?',
  //       options: ['Microsoft ', 'Sales Force' 'Google', 'Amazon'])
  // ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    Future.delayed(Duration.zero, () {
      Provider.of<ExamsProvider>(context, listen: false)
          .loadQuestions(widget.exam.listOfQuestions);
    });
    checkResult();
    // Provider.of<ExamsProvider>(context, listen: false)
    //     .loadQuestions(widget.exam.listOfQuestions);
  }

  checkResult() {
    ExamsService().getExamResult(widget.exam.id!).then((res) => {
          print('res'),
          setState(() {
            loadingCheck = false;
            hasTaken = res['success'];
          })
        });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var questions = widget.exam.listOfQuestions;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Consumer<ExamsProvider>(builder: (context, examsProvider, child) {
        List<ExamQuestionModel> questions = examsProvider.questions;

        return Container(
            // color: Color.fromRGBO(15, 19, 55, 1),
            padding: EdgeInsets.symmetric(
                vertical: size(context).height * 0.1, horizontal: 20),
            child: loadingCheck
                ? Loading(
                    message: "Authenticating User for exam",
                  )
                : Stack(
                    children: [
                      hasTaken
                          ? SafeArea(
                              child: Container(
                              child: Column(children: [
                                Constants.myText('Congratulations ',
                                    type: 'Big'),
                                Constants.topMargin(39),
                                Lottie.asset('assets/lottie/congrats.json',
                                    height: 220, width: 220),
                                Constants.myText(
                                    'You have completed your exams'),
                                Constants.topMargin(19),
                                MyButton(
                                  widthRatio: 0.45,
                                  gradientColors: myOrangeGradientTransparent,
                                  placeHolder: 'View Results',
                                  pressed: () {
                                    Get.to(ExamsResultsPage(
                                      exams: widget.exam,
                                    ));
                                  },
                                )
                              ]),
                            ))
                          : SafeArea(
                              child: Column(
                                children: <Widget>[
                                  Text.rich(TextSpan(
                                      text: 'Question',
                                      style: TextStyle(
                                          color: Colors.blueGrey, fontSize: 30),
                                      children: [
                                        TextSpan(
                                            text:
                                                ' ${examsProvider.questionNumber} / ${questions.length}')
                                      ])),
                                  Divider(
                                    thickness: 1.5,
                                  ),
                                  Constants.myText('${widget.exam.title} Exam',
                                      type: ''),
                                  Constants.topMargin(39),
                                  Expanded(
                                      // flex: 1,
                                      child: PageView.builder(
                                    itemCount: questions.length,
                                    // physics: NeverScrollableScrollPhysics(),
                                    controller: _pageController,
                                    onPageChanged: (index) {
                                      examsProvider.updateQuestionNumber(index);
                                    },
                                    itemBuilder: (ctx, index) {
                                      var question = questions[index];
                                      return QuestionCard(
                                        question: question,
                                        questionIndex: index,
                                      );
                                      // return Container();
                                    },
                                  )),
                                  Constants.topMargin(19),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      MyButton(
                                        placeHolder: 'Back',
                                        pressed: () {
                                          _pageController.previousPage(
                                              duration: Duration(seconds: 1),
                                              curve: Curves.linearToEaseOut);
                                        },
                                        widthRatio: 0.25,
                                        gradientColors:
                                            myOrangeGradientTransparent,
                                      ),
                                      MyButton(
                                          widthRatio: 0.25,
                                          gradientColors:
                                              myOrangeGradientTransparent,
                                          placeHolder:
                                              examsProvider.questionNumber ==
                                                      questions.length
                                                  ? "Finish"
                                                  : 'Next',
                                          pressed: () {
                                            examsProvider.questionNumber ==
                                                    questions.length
                                                ? sumitExam(
                                                    examsProvider.questions)
                                                : _pageController.nextPage(
                                                    duration:
                                                        Duration(seconds: 1),
                                                    curve:
                                                        Curves.linearToEaseOut);
                                          }),
                                    ],
                                  )
                                ],
                              ),
                            ),
                    ],
                  ));
      }),
    );
  }

  sumitExam(questions) async {
    MyDialogs.generalDialog(context,
        title: 'Did you want to submit?',
        message: "Once Submitted you can't take exams again?",
        confirmLabel: 'Submit', confirmClick: () async {
      // await Future.delayed(Duration(seconds: 4));
      await ExamsService().submitExam(widget.exam, questions);
      Navigator.pop(context);
    }).then((value) => checkResult());
    // ;
  }
}
