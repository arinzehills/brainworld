import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/nothing_yet_widget.dart';
import 'package:brainworld/constants/api_utils_constants.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/models/isnewuser_data_model.dart';
import 'package:brainworld/pages/examinations/create_exams/create_exams.dart';
import 'package:brainworld/pages/examinations/take_exams/join_exam_welcome.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Examinations extends StatefulWidget {
  const Examinations({
    Key? key,
  }) : super(key: key);

  @override
  State<Examinations> createState() => _ExaminationsState();
}

class _ExaminationsState extends State<Examinations> {
  late IsNewUserModel userInfoData;
  bool showIntroPage = true;
  var user;
  @override
  void initState() {
    super.initState();
    _getUserRegInfo();

    // var index = widget.index;
  }

  _getUserRegInfo() async {
    var userInfo = await getUserRegInfo();
    var userValue = await AuthService().getuserFromStorage();
    if (this.mounted) {
      setState(() {
        user = userValue;
        userInfoData = IsNewUserModel.fromJson(userInfo);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      drawer: MyDrawer(),
      body: showIntroPage && userInfoData.classRoom == true
          ? NothingYetWidget(
              pageTitle: 'WELCOME TO BRAINWORLD EXAMS',
              pageHeader: "EXAMINATIONS",
              imageURL: 'manwithpc.png',
              pageContentText:
                  'Welcome to Brain world class room examinations \n'
                  'you can fix examinations, join examinations created here.\n',
              onClick: () async {
                var userModel = IsNewUserModel(
                    id: user.id,
                    username: user.full_name,
                    newlyRegistered: true,
                    bookLib: userInfoData.bookLib == false ? false : true,
                    library: userInfoData.library == false ? false : true,
                    lab: userInfoData.lab == false ? false : true,
                    classRoom: true,
                    chat: userInfoData.chat == false ? false : true,
                    regAt: 'regAt');
                AuthService.setIsNewUser(userModel);
                setState(() => {showIntroPage = false});
                // MyNavigate.navigatejustpush(AddToBooks(), context);
              },
            )
          : Column(
              children: [
                NormalCurveContainer(
                  size: size,
                  height: size.height * 0.21,
                  // showDrawer: true,
                  container_radius: 0,
                  // pagetitle: '2',
                  widget: Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Center(
                      child: Column(
                        children: [
                          ImageIcon(
                            AssetImage('assets/images/edit_user.png'),
                            size: 46,
                            color: Colors.white,
                          ),
                          Text(
                            'Create or join an exam',
                            style: TextStyle(color: Colors.white, fontSize: 17),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: size.height * 0.091,
                ),
                Image.asset(
                  "assets/images/manwithpc.png",
                  height: 240,
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Get.to(JoinExamWelcome());
                  },
                  child: Text(
                    'Join Exams',
                    style: TextStyle(
                        color: myhomepageBlue.withOpacity(0.7),
                        fontSize: 22,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 20),
                MyButton(
                  placeHolder: 'Create an Exam',
                  height: 55,
                  isGradientButton: true,
                  isOval: true,
                  gradientColors: myblueGradientTransparent,
                  widthRatio: 0.80,
                  pressed: () async {
                    Get.to(CreateExams());
                  },
                ),
              ],
            ),
    );
  }
}
