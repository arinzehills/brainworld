import 'dart:io';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_networkimage.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class EditCreatorsProfile extends StatefulWidget {
  const EditCreatorsProfile({super.key});

  @override
  State<EditCreatorsProfile> createState() => _EditCreatorsProfileState();
}

class _EditCreatorsProfileState extends State<EditCreatorsProfile> {
  TextStyle labelStyle = TextStyle(color: Color(0xff636DEA));
  bool isEdit = true;
  File? avatarImageFile;
  final _formKey = GlobalKey<FormState>();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String firstName = '';
  String email = '',
      // firstName = user.first_name ?? '',
      bio = '',
      phone = '',
      about = '';
  String city = '', country = '';
  String error = '';

  Widget textField(
          {initialValue,
          multiline = false,
          lableText,
          widthRatio,
          Function(String)? onChanged}) =>
      GestureDetector(
        onDoubleTap: () => setState(() => {isEdit = !isEdit}),
        child: Container(
          margin: EdgeInsets.only(top: 10, bottom: 10),
          width: widthRatio != null ? size(context).width * 0.47 : null,
          child: TextFormField(
            initialValue: initialValue ?? '',
            readOnly: isEdit,
            maxLines: multiline ? 3 : null,
            decoration: InputDecoration(
              labelText: lableText ?? 'First Name',
              labelStyle: labelStyle,
            ),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Please enter your last name';
              }
              return null;
            },
            onChanged: onChanged,
            // onSaved: (value) => _lastName = value,
          ),
        ),
      );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: FutureBuilder<User?>(
            future: AuthService().getuserFromStorage(),
            builder: (ctx, AsyncSnapshot snapshot) {
              if (snapshot.data == null) {
                return Loading();
              }
              User user = snapshot.data!;

              return SingleChildScrollView(
                  child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(15).copyWith(top: 40),
                    height: size(context).height * 0.33,
                    decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.vertical(bottom: Radius.circular(0)),
                        color: myhomepageBlue),
                    child: Wrap(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              icon: Icon(
                                Icons.arrow_back_outlined,
                                color: Colors.white,
                                size: 29,
                              ),
                            ),
                            InkWell(
                              onTap: () => setState(() => {isEdit = !isEdit}),
                              child: !isEdit
                                  ? Icon(
                                      Icons.cancel_rounded,
                                      color: Colors.white,
                                      size: 31,
                                    )
                                  : Text(
                                      'Edit',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 19),
                                    ),
                            )
                          ],
                        ),
                        Center(
                          child: Column(
                            children: [
                              avatarImageFile == null
                                  ? MyNetworkImage(
                                      // imgUrl: userData['EditCreatorsprofilePicture'],
                                      imgUrl: user.profilePicture,
                                      height: 70,
                                      width: 70,
                                    )
                                  : ClipRRect(
                                      //if user pick a file show this
                                      borderRadius: BorderRadius.circular(45),
                                      child: Image.file(
                                        avatarImageFile!,
                                        width: 80,
                                        height: 80,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                              TextButton(
                                  onPressed: selectImage,
                                  child: Constants.myText('Change Photo',
                                      color: white, type: "Medium")),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Form(
                    key: _formKey,
                    child: Container(
                      margin: EdgeInsets.only(top: size(context).height * 0.3),
                      padding: EdgeInsets.all(10.3),
                      child: Column(
                        children: [
                          textField(
                            lableText: 'Full Name',
                            initialValue: user.full_name ?? 'No first name',
                            onChanged: (val) {
                              if (mounted) {
                                setState(() => firstName = val);
                              }
                            },
                          ),
                          textField(
                            lableText: 'Bio',
                            initialValue: user.bio,
                            onChanged: (val) {
                              setState(() => bio = val);
                            },
                          ),
                          textField(
                            lableText: 'About',
                            initialValue: user.about,
                            multiline: true,
                            onChanged: (val) {
                              setState(() => about = val);
                            },
                          ),
                          Container(
                            // width: size(context).width * 0.4,
                            child: Row(
                              children: [
                                textField(
                                  lableText: 'Country',
                                  initialValue: 'No Country Added',
                                  widthRatio: true,
                                  onChanged: (val) {
                                    setState(() => country = val);
                                  },
                                ),
                                textField(
                                  lableText: 'City',
                                  initialValue: 'No City Added',
                                  widthRatio: true,
                                  onChanged: (val) {
                                    setState(() => city = val);
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 40,
                          ),
                          MyButton(
                              placeHolder: 'Save',
                              disabled: isEdit,
                              gradientColors: myOrangeGradientTransparent,
                              pressed: () async {
                                var dataToUpdate = {
                                  'first_name': firstName,
                                  'phone': phone,
                                  'email': email,
                                  'bio': bio,
                                  'about': about,
                                  'city': city,
                                  'country': country,
                                  'token': user.token!
                                };
                                // print(data to);

                                Constants.showLoader(context);
                                var response = await AuthService()
                                    .updateUser(dataToupdate: dataToUpdate);
                                Get.back();
                                if (response['success'] == true) {
                                  setState(() {});
                                  Constants.showSnackbarMessage(
                                      response['message'], context);
                                } else {
                                  setState(() => error = response['message']);
                                }
                                setState(() => {});
                              })
                        ],
                      ),
                    ),
                  )
                ],
              ));
            }));
  }

  Future selectImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (result == null) return;
    final path = result.files.single.path!;

    setState(() => avatarImageFile = new File(path));
    uploadImage(avatarImageFile);
  }

  Future uploadImage(EditCreatorsprofilePic) async {
    AuthService().updateProfilePicture(avatarImageFile!).then((response) => {
          print('response'),
          print(response),
          if (response['success'] == true)
            {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  backgroundColor: myhomepageBlue,
                  content: Text(response['message'] ?? ' Successfully')))
            }
          else
            {print('failure')}
        });

    setState(() {});
  }
}
