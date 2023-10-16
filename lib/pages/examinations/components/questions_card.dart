import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.question,
  });

  final ExamQuestionModel question;

  @override
  Widget build(BuildContext context) {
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
          ...List.generate(question.options.length,
              (index) => QuestionOptionWidget(option: question.options[index])),
        ],
      ),
    );
  }
}

class QuestionOptionWidget extends StatelessWidget {
  String option;
  bool isAnswer;
  final VoidCallback? onTap;
  QuestionOptionWidget(
      {super.key, required this.option, this.onTap, this.isAnswer = true});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        margin: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
            border:
                Border.all(width: 1, color: isAnswer ? success : Colors.grey)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Constants.myText(' ${option}',
                color: isAnswer ? success : Colors.grey),
            Container(
              height: 26,
              width: 26,
              decoration: BoxDecoration(
                  color: isAnswer ? success : Colors.white,
                  border: Border.all(
                    color: isAnswer ? Colors.white : Colors.grey,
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
