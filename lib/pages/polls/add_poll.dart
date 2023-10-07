import 'dart:io';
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
  File? image;
  String imagename = '';
  List options = [
    {'image': '', 'question': ''},
    {'image': '', 'question': ''},
  ];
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
              height: size(context).height * 0.21),
          Constants.topMargin(30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Column(
              children: [
                MyTextField(
                  hintText: 'Enter Your Question',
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
                              child: TextField(
                                // controller: options[index],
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
                          if (options.length - 1 == index && options.length < 4)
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
                MyButton(
                    placeHolder: 'Post Poll',
                    isGradientButton: true,
                    widthRatio: 0.6,
                    isOval: true,
                    gradientColors: myOrangeGradientTransparent,
                    pressed: () => {})
              ],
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
