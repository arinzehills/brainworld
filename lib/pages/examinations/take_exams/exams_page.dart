import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/examinations/components/questions_card.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:flutter/material.dart';

class ExamsPage extends StatefulWidget {
  const ExamsPage({super.key});

  @override
  State<ExamsPage> createState() => _ExamsPageState();
}

class _ExamsPageState extends State<ExamsPage> {
  late PageController _pageController;
  List<ExamQuestionModel> listOfQuestions = [
    ExamQuestionModel(question: 'How are u', options: ['Fine ', 'Not Fine']),
    ExamQuestionModel(
        question: 'Flutter is owned by',
        options: ['Facebook ', 'Google', 'Amazon']),
    ExamQuestionModel(
        question: 'Angular is owned by?',
        options: ['Microsoft ', 'Sales Force' 'Google', 'Amazon'])
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        // color: Color.fromRGBO(15, 19, 55, 1),
        padding: EdgeInsets.symmetric(
            vertical: size(context).height * 0.1, horizontal: 20),
        child: Stack(
          children: [
            SafeArea(
              child: Column(
                children: <Widget>[
                  Text.rich(TextSpan(
                      text: 'Question',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 30),
                      children: [
                        TextSpan(text: '/${listOfQuestions.length}')
                      ])),
                  Divider(
                    thickness: 1.5,
                  ),
                  Constants.topMargin(39),
                  Expanded(
                      // flex: 1,
                      child: PageView.builder(
                    itemCount: listOfQuestions.length,
                    // physics: NeverScrollableScrollPhysics(),
                    controller: _pageController,
                    onPageChanged: (index) {},
                    itemBuilder: (ctx, index) {
                      var question = listOfQuestions[index];
                      return QuestionCard(question: question);
                      // return Container();
                    },
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
