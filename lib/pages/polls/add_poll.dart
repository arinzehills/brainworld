import 'dart:io';
import 'package:brainworld/components/bottomnavigation.dart';
import 'package:brainworld/pages/polls/polls.dart';
import 'package:brainworld/services/polls_service.dart';
import 'package:path/path.dart' as Path;
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/nothing_yet_widget.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class AddPoll extends StatefulWidget {
  const AddPoll({Key? key}) : super(key: key);

  @override
  State<AddPoll> createState() => _AddPollState();
}

class _AddPollState extends State<AddPoll> {
  final _formKey = GlobalKey<FormState>();
  File? image;
  String imagename = '';
  String question = '';
  List options = [
    {'image': '', 'value': ''},
    {'image': '', 'value': ''},
  ];

  var error = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NormalCurveContainer(
              widget: Padding(
                padding: const EdgeInsets.all(48.0),
                child: Center(
                    child: Text(
                  'Add a poll ',
                  style: TextStyle(color: Colors.white),
                )),
              ),
              size: size(context),
              height: size(context).height * 0.22),
          Constants.topMargin(30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  MyTextField(
                    hintText: 'Enter Your Question',
                    value: question,
                    validator: (val) => val!.isEmpty ? 'Required' : null,
                    onChanged: (val) => setState(() => question = val),
                  ),
                  Constants.topMargin(10),
                  ListView.builder(
                    itemCount: options.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          // direction: Axis.horizontal,
                          children: [
                            // IconButton(
                            //     icon: RadiantGradientMask(
                            //       child: Icon(
                            //         IconlyBold.image,
                            //         color: myhomepageLightBlue,
                            //         size: 29.83,
                            //       ),
                            //     ),
                            //     onPressed: selectImage),
                            Expanded(
                              child: SizedBox(
                                width: 10,
                                // height: 80,
                                child: TextFormField(
                                  // controller: options[index],
                                  validator: (val) => val!.isEmpty
                                      ? 'Please Input an option'
                                      : null,
                                  onChanged: (val) => setState(
                                      () => options[index]['value'] = val),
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
                                  setState(() => {
                                        options.add({'image': '', 'value': ''})
                                      });
                                },
                              )
                          ],
                        ),
                      );
                    },
                  ),
                  MyButton(
                      placeHolder: 'Post Poll',
                      isGradientButton: true,
                      widthRatio: 0.6,
                      isOval: true,
                      gradientColors: myOrangeGradientTransparent,
                      pressed: () async {
                        if (_formKey.currentState!.validate()) {
                          var response =
                              await PollService().addPoll(question, options);
                          print('response at add poll');
                          print(response);
                          if (response['success'] == true) {
                            Navigator.pop(context);
                            snackBar(
                                Polls(), context, 'Added Poll successfully');
                          } else {
                            setState(() => error = response['message']);
                          }
                        }
                      })
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future selectImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (result == null) return;
    final path = result.files.single.path!;

    setState(() => image = new File(path));

    final bookCoverName = Path.basename(image!.path);
    setState(() {
      imagename = bookCoverName;
    });
    print('book names ' + bookCoverName);

    // final fileExtension = Path.extension(file!.path);
  }
}
