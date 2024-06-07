import 'package:brainworld/components/bottomnavcomponents/bottomnavcomponents.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/controllers/chat_controller.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/auth_screens/verifyuser.dart';
import 'package:brainworld/pages/books_library/books_library.dart';
import 'package:brainworld/pages/chats/chat.dart';
import 'package:brainworld/pages/homepage.dart';
import 'package:brainworld/pages/laboratory/lab_home.dart';
import 'package:brainworld/pages/laboratory/simulations/pendulumsimulation/pendulum_simulation.dart';
import 'package:brainworld/pages/laboratory/simulations/springsimulation/my_spring_simulation.dart';
import 'package:brainworld/pages/library/library.dart';
import 'package:brainworld/pages/library/user_library.dart';
import 'package:brainworld/pages/library/welcome/library_welcome.dart';
import 'package:brainworld/pages/purchased/purchased.dart';
import 'package:brainworld/pages/user/profile.dart';
import 'package:brainworld/pages/user/settings_page.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socket_io_client/socket_io_client.dart';

class BottomNavigation extends StatefulWidget {
  final int? index;

  const BottomNavigation({Key? key, this.index}) : super(key: key);

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation>
    with SingleTickerProviderStateMixin {
  late Socket socket;
  ChatController chatUsersListController = ChatController();

  final PageStorageBucket _bucket = PageStorageBucket();
  late AnimationController _popup_animation_controller;
  bool get isForwardAnimation =>
      _popup_animation_controller.status == AnimationStatus.forward ||
      _popup_animation_controller.status == AnimationStatus.completed;
  late int _selectedIndex = widget.index ?? 0;
  bool showuploadPopup = false, loading = false;

  @override
  void initState() {
    _popup_animation_controller = AnimationController(
      value: 0,
      duration: Duration(milliseconds: 500),
      reverseDuration: Duration(milliseconds: 1000),
      vsync: this,
    )..addStatusListener((status) => {setState(() {})});
  }

  @override
  void dispose() {
    _popup_animation_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = <Widget>[
      MyHomePage(
        title: 'Home',
      ),
      // Purchased(),
      Library(),
      Chat(
          // chatUsersListController: chatUsersListController,
          ),
      LabHome(),
      // MySpringSimulation(),
      BooksLibrary(),
      SettingsPage(),
    ];
    return Scaffold(
        body: PageStorage(
          bucket: _bucket,
          child: Stack(
            children: [
              pages[_selectedIndex],
              FutureBuilder<User?>(
                  future: AuthService().getuserFromStorage(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return SizedBox();
                    }
                    final user = snapshot.data;
                    return user!.isVerified!
                        ? SizedBox()
                        : buildVerifyAccount(context, user);
                  }),
              showuploadPopup
                  ? Positioned(
                      bottom: 40,
                      left: size(context).width * 0.1,
                      child: uploadPopUp(_popup_animation_controller))
                  : SizedBox(),
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: myhomepageBlue.withOpacity(0.07),
          shape: CircularNotchedRectangle(),
          notchMargin: 5,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                // crossAxisAlignment: CrossAxisAlignment.e,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  bottomNavIcon(
                    number: 0,
                    name: 'Home',
                  ),
                  bottomNavIcon(
                      name: 'Library',
                      number: 1,
                      svgImage: 'assets/svg/libraryicon.svg'),
                  bottomNavIcon(
                      name: 'Chats',
                      number: 2,
                      svgImage: 'assets/svg/chatsbubble.svg'),
                ],
              ),
              SizedBox(
                width: 20,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  bottomNavIcon(
                      name: 'Lab',
                      number: 3,
                      svgImage: 'assets/svg/laboratory.svg'),
                  bottomNavIcon(
                      name: 'Books',
                      number: 4,
                      svgImage: 'assets/svg/booksicon.svg'),
                  bottomNavIcon(
                      name: 'More',
                      number: 5,
                      svgImage: 'assets/svg/profileicon.svg'),
                ],
              ),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            isForwardAnimation
                ? _popup_animation_controller.reverse()
                : _popup_animation_controller.forward();
            setState(() {
              showuploadPopup = !showuploadPopup;
            });
            // Navigator.push(
            //     context, MaterialPageRoute(builder: (context) => CreateRecord()));
          },
          backgroundColor: Colors.transparent,
          child: Container(
            width: 60,
            height: 60,
            padding: EdgeInsets.all(15),
            child: SvgPicture.asset(
                !showuploadPopup
                    ? 'assets/svg/uploadicon.svg'
                    : 'assets/svg/arrowdown.svg',
                height: 20,
                fit: BoxFit.scaleDown,
                color: Colors.white,
                semanticsLabel: 'A red up arrow'),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: myblueGradientTransparent)),
          ),
        ));
  }

  Align buildVerifyAccount(BuildContext context, User user) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            boxShadow: Constants.myBoxShadow,
            color: white,
            borderRadius: BorderRadius.circular(20).copyWith(
                bottomLeft: Radius.circular(0),
                bottomRight: Radius.circular(0))),
        child: Row(
          children: [
            Container(
                padding: EdgeInsets.all(10),
                width: size(context).width * 0.7,
                decoration: BoxDecoration(
                    color: danger.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10)),
                child: Wrap(
                  children: [
                    Icon(Icons.info, color: danger),
                    Constants.myText(
                      'You have not verify your account',
                    )
                  ],
                )),
            Flexible(
              child: MyButton(
                  placeHolder: 'Verify',
                  isOval: true,
                  loadingState: loading,
                  height: 35,
                  widthRatio: 0.35,
                  gradientColors: myblueGradient,
                  pressed: () async {
                    setState(() => loading = true);
                    var response = await AuthService().resendOTP(user.email);
                    if (response['success'] == true) {
                      snackBar(VerifyUser(email: user.email, user_id: user.id),
                          context, 'OTP sent to email');
                    } else {
                      Constants.showSnackbarMessage('Error occured', context,
                          color: Colors.red);
                      setState(() => loading = false);
                    }
                  }),
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomNavIcon({
    name,
    number,
    svgImage,
  }) {
    return IconButton(
        // minWidth: 1,
        onPressed: () {
          setState(() {
            _selectedIndex = number;
          });
        },
        icon: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          RadiantGradientMask(
            isGrey: _selectedIndex == number ? false : true,
            child: SvgPicture.asset(svgImage ?? 'assets/svg/homeicon.svg',
                height: 18,
                fit: BoxFit.fill,
                color: iconsColor,
                semanticsLabel: 'A red up arrow'),
          ),
          _selectedIndex == number
              ? Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Text(name,
                      style: TextStyle(
                        color:
                            _selectedIndex == 0 ? myhomepageBlue : Colors.grey,
                      )),
                )
              : SizedBox()
        ]));
  }
}
