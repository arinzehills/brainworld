import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:brainworld/components/custom_tab.dart';
import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_networkimage.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/controllers/chat_controller.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/chats/chat_detail.dart';
import 'package:brainworld/pages/fullresourcepage/full_photo_page.dart';
import 'package:brainworld/pages/homepage/components/reactionicon.dart';
import 'package:brainworld/pages/library/user_library.dart';
import 'package:brainworld/pages/library/welcome/library_welcome.dart';
import 'package:brainworld/pages/user/edit_creators_profile.dart';
import 'package:brainworld/pages/user/profile.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/creators_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'components/profile_list.dart';

class CreatorsProfile extends StatefulWidget {
  const CreatorsProfile({Key? key, required this.user_id}) : super(key: key);
  final String user_id;
  @override
  _CreatorsProfileState createState() => _CreatorsProfileState();
}

class _CreatorsProfileState extends State<CreatorsProfile> {
  var user;
  late User currentUser;
  bool isPageOwner = false, loading = false;
  File? avatarImageFile;

  @override
  void initState() {
    getUserInfo();
    super.initState();
  }

  getUserInfo() async {
    var userFromStorage = await AuthService().getuserFromStorage();
    var userFromNetwork = await AuthService().getAUser(widget.user_id);
    setState(() => {
          user = userFromNetwork,
          currentUser = userFromStorage!,
          isPageOwner = userFromNetwork!.id == userFromStorage.id
        });

    print('userFrom');
    print(userFromNetwork!.toJson());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      body: user == null
          ? Loading()
          : SafeArea(
              child: SingleChildScrollView(
                child: Stack(children: [
                  Builder(
                    builder: (context) => Column(
                      children: [
                        NormalCurveContainer(
                          showBackButton: true,
                          height: size(context).height * 0.24,
                          pagetitle: isPageOwner
                              ? 'My Creators Profile'
                              : '${user.full_name} Info',
                          rightWidget: isPageOwner
                              ? ReactionIcon(
                                  onClick: () {
                                    Get.to(EditCreatorsProfile());
                                  },
                                  iconUrl: 'assets/svg/user_edit.svg',
                                  iconColor: white,
                                )
                              : SizedBox(),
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
                        ),
                        Padding(
                            padding: EdgeInsets.all(20)
                                .copyWith(top: size(context).height * 0.1),
                            child: Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              // crossAxisAlignment: ,
                              children: [
                                Constants.myText(user.bio),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    _buildColumnText('Subscribers',
                                        user.subscribers.length.toString()),
                                    _buildColumnText('Articles', "23")
                                  ],
                                ),
                                Constants.topMargin(20),
                                Row(
                                  mainAxisAlignment: isPageOwner
                                      ? MainAxisAlignment.center
                                      : MainAxisAlignment.spaceAround,
                                  children: [
                                    MyButton(
                                      placeHolder: isPageOwner
                                          ? "Edit Profile"
                                          : user.subscribers
                                                  .contains(currentUser.id)
                                              ? "Unsubscribe"
                                              : 'Subscribe',
                                      loadingState: loading,
                                      pressed: isPageOwner
                                          ? () => Get.to(EditCreatorsProfile())
                                          : () async {
                                              setState(() => loading = true);
                                              var res = await CreatorsService()
                                                  .subscribeToCreator(
                                                      subscribing_to_id:
                                                          user!.id);
                                              getUserInfo();
                                              setState(() => loading = false);
                                            },
                                      widthRatio: 0.31,
                                      height: 40,
                                      gradientColors: myblueGradientTransparent,
                                    ),
                                    isPageOwner
                                        ? SizedBox()
                                        : MyButton(
                                            placeHolder: 'Message',
                                            child:
                                                Icon(IconlyBold.send, size: 15),
                                            pressed: () {
                                              Get.to(ChangeNotifierProvider(
                                                create: (context) =>
                                                    ChatController(),
                                                child: ChatDetail(
                                                  sendersId: currentUser.id,
                                                  clickeduserid: user.id,
                                                  senderEmail:
                                                      currentUser.email,
                                                  // clickedEmail: widget.clickedEmail,
                                                ),
                                              ));
                                            },
                                            widthRatio: 0.31,
                                            height: 40,
                                            gradientColors:
                                                myOrangeGradientTransparent,
                                          )
                                  ],
                                ),
                                Constants.topMargin(20),
                                Constants.myText('About', type: "Medium"),
                                Constants.myText(user.about,
                                    type: "Normal", maxLines: 10),
                                // Container(
                                //   height: 400,
                                //   child: CustomTab(
                                //     widgetsItems: [
                                //       LibraryWelcome(),
                                //       UserLibrary(),
                                //       Container()
                                //     ],
                                //     items: ['Articles', 'Books', "Courses"],
                                //   ),
                                // ),
                              ],
                            )),
                      ],
                    ),
                  ),
                  Positioned(
                    child: Padding(
                      padding:
                          EdgeInsets.only(top: size(context).height * 0.18),
                      child: Center(
                        child: InkWell(
                          // onTap: () => MyNavigate.navigatejustpush(FullPhotoPage(url: url), context),
                          child: avatarImageFile == null
                              ? MyNetworkImage(
                                  imgUrl: user.profilePicture,
                                  height: 80,
                                  width: 80,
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
                  !isPageOwner
                      ? SizedBox()
                      : Positioned(
                          child: Padding(
                          padding: EdgeInsets.only(
                              top: size(context).height * 0.23, left: 61),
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
                ]),
              ),
            ),
    );
  }

  _buildColumnText(title, value) {
    return Column(
      children: [
        Constants.myText(value, type: 'Medium'),
        Constants.myText(title),
      ],
    );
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
