import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_networkimage.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/pages/fullresourcepage/full_photo_page.dart';
import 'package:brainworld/pages/homepage/components/reactionicon.dart';
import 'package:brainworld/pages/user/bookmarks_page.dart';
import 'package:brainworld/pages/user/profile.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'components/profile_list.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  _EditProfileState createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  var user;

  File? avatarImageFile;

  @override
  void initState() {
    getUserFromStorage();
    super.initState();
  }

  getUserFromStorage() async {
    var userValue = await AuthService().getuserFromStorage();
    setState(() {
      user = userValue;
    });
    print('userFrom');
    print(userValue!.toJson());
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    // final user= Provider.of<MyUser>(context);
    var currentFocus;

    unfocus() {
      currentFocus = FocusScope.of(context);

      if (!currentFocus.hasPrimaryFocus) {
        currentFocus.unfocus();
      }
    }

    return user == null
        ? Loading()
        : StreamBuilder(
            stream: null,
            builder: (context, snapshot) {
              // if(snapshot.hasData){
              // UserDetail? userData= snapshot.data ;
              String name = user.full_name ?? 'no name';
              String address = user.address ?? 'no address yet';
              String phone = user.phone ?? 'no phone no added';
              String email = user.email ?? 'Your email';

              List<UserWidget> title = [
                UserWidget(
                    title: name, leading: Icons.person, titleType: 'full_name'),
                UserWidget(
                    title: phone,
                    leading: Icons.mobile_friendly,
                    titleType: 'phone'),
                UserWidget(
                    title: address,
                    leading: Icons.location_on,
                    titleType: 'address'),
                UserWidget(
                    title: email,
                    leading: Icons.email_outlined,
                    titleType: 'email'),
                // UserWidget(title: '******',leading: Icons.password),
              ];
              return Scaffold(
                drawer: MyDrawer(),
                body: SafeArea(
                  child: SingleChildScrollView(
                    child: Stack(children: [
                      Builder(
                        builder: (context) => Column(
                          children: [
                            NormalCurveContainer(
                              showBackButton: true,
                              height: size.height * 0.24,
                              pagetitle: 'Edit Profile',
                              imageUrl: 'assets/svg/arrowback.svg',
                              widget: Padding(
                                padding: const EdgeInsets.only(top: 18.0),
                                child: Center(
                                  child: Text(
                                    user.full_name,
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 30),
                                  ),
                                ),
                              ),
                              rightWidget: Center(
                                  child: IconButton(
                                onPressed: () {},
                                icon: ReactionIcon(
                                  iconUrl: 'assets/svg/saveposticon.svg',
                                  iconHeight: 26,
                                  iconColor: Colors.white,
                                  onClick: () {
                                    Get.to(BookMarksPage());
                                  },
                                ),
                              )),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 28.0),
                              child: ListView.separated(
                                itemCount: title.length,
                                shrinkWrap: true,
                                padding: EdgeInsets.only(top: 16),
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return ProfileList(
                                    name: title[index].title,
                                    nameField: title[index].titleType,
                                    leading: title[index].leading,
                                    suffix: Icons.edit,
                                  );
                                },
                                separatorBuilder:
                                    (BuildContext context, int index) =>
                                        Container(
                                  height: 2,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.vertical(
                                          bottom: Radius.circular(50)),
                                      gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: myOrangeGradientTransparent)),
                                ),
                              ),
                            ),
                            Container(
                              height: 2,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(50)),
                                  gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        myhomepageOrange,
                                        myhomepageLightOrange
                                      ])),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        child: Padding(
                          padding: EdgeInsets.only(top: size.height * 0.18),
                          child: Center(
                            child: InkWell(
                              // onTap: () => MyNavigate.navigatejustpush(FullPhotoPage(url: url), context),
                              child: avatarImageFile == null
                                  ? MyNetworkImage(
                                      imgUrl: user.profilePicture,
                                    )
                                  : ClipRRect(
                                      //if user pick a file show this
                                      borderRadius: BorderRadius.circular(45),
                                      child: Image.file(
                                        avatarImageFile!,
                                        width: 90,
                                        height: 90,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          child: Padding(
                        padding:
                            EdgeInsets.only(top: size.height * 0.23, left: 61),
                        child: Center(
                          child: CircleAvatar(
                              backgroundColor: Colors.cyan[100],
                              maxRadius: 15,
                              child: IconButton(
                                  onPressed: selectImage,
                                  icon: Icon(
                                    Icons.camera_alt,
                                    size: 17,
                                    color: myhomepageBlue,
                                  ))),
                        ),
                      )),
                      Positioned(
                          child: Padding(
                        padding: EdgeInsets.only(top: size.height * 0.8),
                        child: Center(
                            child: MyButton(
                          placeHolder: 'Back',
                          pressed: () => {Navigator.pop(context)},
                          isGradientButton: true,
                          gradientColors: myblueGradientTransparent,
                        )),
                      ))
                    ]),
                  ),
                ),
              );
            });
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

  Future uploadImage(profilePic) async {
    AuthService()
        .updateProfilePicture(profilePic)
        .then((response) => print(response));
  }
}
