import 'dart:io';
import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/examquestion_model.dart';
import 'package:brainworld/pages/examinations/components/exams_tiles.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class AddQuestions extends StatefulWidget {
  var examsQuestions = <ExamQuestionModel>[];
  Function(List<ExamQuestionModel>) onUpdateList;
  AddQuestions({required this.examsQuestions, required this.onUpdateList});

  @override
  _AddQuestionsState createState() => _AddQuestionsState();
}

class UserData {}

class _AddQuestionsState extends State<AddQuestions> {
  List<String> options = [
    '',
    '',
  ];

  String sub_title = '';
  String question = '';
  String answer = '';
  String error = '';
  bool showUploadBox = false;
  bool showaddContentWidget = false;

  bool loading = false;

  @override
  void initState() {
    super.initState();
  }

  Future AddQuestions(uid, File? video) async {}

  addintoallarrays(question, answer, options) {
    print(options);
    widget.examsQuestions.add(ExamQuestionModel(
        question: question, answer: answer, options: options));
    widget.onUpdateList(widget.examsQuestions);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    // print('widget.courseinfo!.video ${widget.courseinfo!.video}');
    return Scaffold(
      drawer: MyDrawer(),
      body: Stack(children: [
        SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Builder(
            builder: (context) => Column(
              children: [
                //user has started adding course contents
                widget.examsQuestions.isNotEmpty
                    ? ExamsTilePage(
                        examsQuestions: widget.examsQuestions,
                      )
                    : noCourseContents(),
                buildAddBtn(widget.examsQuestions),
                //this widgets shows or hides if the user
                //hits the plus button to add contents
                showaddContentWidget == true ? addCourseContents() : SizedBox()
              ],
            ),
          ),
        ),
        widget.examsQuestions.isEmpty || showaddContentWidget == true
            ? SizedBox()
            : Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: size.height * 0.8),
                  child: Center(
                      child: MyButton(
                    isGradientButton: true,
                    gradientColors: myOrangeGradientTransparent,
                    loadingState: loading,
                    placeHolder: 'UPLOAD',
                    pressed: () async {},
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0),
                      child: ImageIcon(
                        AssetImage('assets/images/uploads_blue.png'),
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                  )),
                ))
      ]),
    );
  }

  Widget buildAddBtn(coursesContent) {
    return Padding(
        padding: const EdgeInsets.only(right: 18.0),
        child: Row(
          mainAxisAlignment: coursesContent.isEmpty
              ? MainAxisAlignment.center
              : MainAxisAlignment.end,
          children: [
            IconButton(
              iconSize: 40,
              icon: RadiantGradientMask(
                child: Icon(
                  IconlyBold.plus,
                  // size: 60,
                  color: Colors.white,
                ),
              ),
              onPressed: () {
                // setState(() => {options.add('')});
                // examsQuestions.add(value)
                print(showaddContentWidget);
                if (showaddContentWidget == false) {
                  setState(() {
                    showaddContentWidget = true;
                  });
                } else {
                  setState(() {
                    showaddContentWidget = false;
                  });
                }
              },
            ),
          ],
        ));
  }

  final _formKey = GlobalKey<FormState>();

  Widget addCourseContents() => SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20).copyWith(bottom: 30.0),
          child: Form(
            key: _formKey,
            child: Wrap(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  MyTextField(
                    hintText: 'Enter Your Question',
                    value: question,
                    validator: (val) => val!.isEmpty ? 'Required' : null,
                    onChanged: (val) => setState(() => question = val),
                  ),
                  Constants.topMargin(15),
                  MyTextField(
                    hintText: 'Enter The Answer',
                    value: answer,
                    validator: (val) => val!.isEmpty ? 'Required' : null,
                    onChanged: (val) => setState(() => answer = val),
                  ),
                  ListView.builder(
                    itemCount: options.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          // direction: Axis.horizontal,
                          children: [
                            Expanded(
                              child: SizedBox(
                                width: 10,
                                // height: 80,
                                child: TextFormField(
                                  // controller: options[index],
                                  validator: (val) => val!.isEmpty
                                      ? 'Please Input an option'
                                      : null,
                                  onChanged: (val) =>
                                      setState(() => options[index] = val),
                                  decoration: InputDecoration(
                                      labelText: 'Choice ${index + 1}',
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      suffixIcon: Container(
                                        width: 60,
                                        height: 60,
                                        decoration: index < 2
                                            ? null
                                            : BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                gradient: LinearGradient(
                                                    colors: myblueGradient)),
                                        child: IconButton(
                                            onPressed: () {
                                              setState(
                                                  () => {options.remove('')});
                                            },
                                            icon: Icon(
                                              Icons.remove,
                                              color: Colors.white,
                                            )),
                                      )),
                                ),
                              ),
                            ),
                            if (options.length - 1 == index &&
                                options.length < 4)
                              IconButton(
                                icon: RadiantGradientMask(
                                  child: Icon(
                                    IconlyBold.plus,
                                    color: Colors.white,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() => {options.add('')});
                                },
                              )
                          ],
                        ),
                      );
                    },
                  ),
                  Constants.errorText(error),
                  Constants.topMargin(10),
                  Padding(
                    padding: EdgeInsets.all(0.0).copyWith(right: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        MyButton(
                          placeHolder: 'Add',
                          isOval: true,
                          widthRatio: 0.4,
                          gradientColors: myblueGradientTransparent,
                          isGradientButton: true,
                          pressed: () {
                            if (_formKey.currentState!.validate()) {
                              addintoallarrays(question, answer, options);
                              setState(() {
                                error = '';
                                showaddContentWidget = false;
                                options = ['', ''];
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ]),
          ),
        ),
      );
  Widget noCourseContents() => Padding(
        padding: EdgeInsets.all(8.0).copyWith(top: 15),
        child: Container(
          child: Center(
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Start adding questions!',
                  style: TextStyle(color: Colors.amber, fontSize: 17),
                )
              ],
            ),
          ),
        ),
      );
}
