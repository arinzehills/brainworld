import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:brainworld/pages/examinations/components/questions_card.dart';
import 'package:flutter/material.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/pages/examinations/components/exams_tiles.dart';
import 'package:brainworld/pages/upload/course/model/course.dart';
import 'package:brainworld/pages/upload/course/model/course_tile.dart';
import 'package:flutter/material.dart';

class ExamsTilePage extends StatelessWidget {
  final Course? course;
  final List<ExamQuestionModel> examsQuestions;
  Function(List<ExamQuestionModel>)? onUpdateList;

  ExamsTilePage(
      {Key? key,
      this.course,
      this.onUpdateList,
      this.examsQuestions = const []})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: ScrollPhysics(),
      children: examsQuestions
          .map((question) => ExamTileWidget(
                question: question,
                examsQuestions: examsQuestions,
                index: examsQuestions.indexOf(question),
              ))
          .toList(),
    );
  }
}

class ExamTileWidget extends StatefulWidget {
  List<ExamQuestionModel> examsQuestions;
  ExamTileWidget({
    super.key,
    required this.question,
    required this.examsQuestions,
    required this.index,
  });
  ExamQuestionModel question;
  int index;
  @override
  State<ExamTileWidget> createState() => _ExamTileWidgetState();
}

class _ExamTileWidgetState extends State<ExamTileWidget> {
  bool isExpanded = false;

  void handleToggleSize() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  void handleDelete() {
    print('widget.index');
    print(widget.index);
    setState(() {
      widget.examsQuestions.removeAt(widget.index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: handleToggleSize,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: AnimatedSize(
              duration: Duration(milliseconds: 400),
              clipBehavior: Clip.hardEdge,
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 3, horizontal: 20),
                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 20)
                    .copyWith(right: 5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                        colors: mysocialblueGradient,
                        begin: Alignment.topCenter)),
                // height: isExpanded ? sized : 50,
                child: Wrap(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Constants.myText(widget.question.question),
                        IconButton(
                            onPressed: handleToggleSize,
                            color: myhomepageBlue,
                            icon: Icon(Icons.expand_circle_down_rounded))
                      ],
                    ),
                    if (isExpanded)
                      ...List.generate(
                          widget.question.options.length,
                          (index) => QuestionOptionWidget(
                              isAnswer: widget.question.options[index] ==
                                  widget
                                      .question.answer, //if option is == answr
                              option: widget.question.options[index])),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
              onPressed: handleDelete,
              color: Colors.red,
              icon: Icon(Icons.delete)),
        ],
      ),
    );
  }
}
