import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:brainworld/providers/exams_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.question,
    required this.questionIndex,
  });

  final ExamQuestionModel question;
  final int questionIndex;

  @override
  Widget build(BuildContext context) {
    return Consumer<ExamsProvider>(builder: (context, examsProvider, child) {
      return Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: myblueGradient,
            ),
            borderRadius: BorderRadius.circular(25)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Constants.myText(question.question, color: Colors.white),
            ...List.generate(
                question.options.length,
                (index) => QuestionOptionWidget(
                      option: question.options[index],
                      isAnswer:
                          question.selectedAnswer == question.options[index],
                      onTap: () {
                        print(question.selectedAnswer);
                        print(question.options[index]);
                        examsProvider.addSelectedOption(
                          questionIndex,
                          question.options[index],
                        );
                      },
                    )),
          ],
        ),
      );
    });
  }
}

class QuestionOptionWidget extends StatelessWidget {
  String option;

  bool isAnswer;
  final VoidCallback? onTap;
  QuestionOptionWidget(
      {super.key, required this.option, this.onTap, this.isAnswer = false});
  @override
  Widget build(BuildContext context) {
    var containerColor = isAnswer ? success : Colors.white;
    var contentsColor = isAnswer ? success : Colors.grey;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        margin: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
            border: Border.all(width: 1, color: contentsColor)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Constants.myText(' ${option}', color: contentsColor),
            Container(
              height: 26,
              width: 26,
              decoration: BoxDecoration(
                  color: containerColor,
                  border: Border.all(
                    color: containerColor,
                  ),
                  borderRadius: BorderRadius.circular(50)),
              child: Icon(
                isAnswer ? Icons.done : Icons.close,
                size: 15,
                color: isAnswer ? Colors.white : Colors.grey,
              ),
            )
          ],
        ),
      ),
    );
  }
}
