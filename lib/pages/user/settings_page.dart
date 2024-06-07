import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/auth_screens/login.dart';
import 'package:brainworld/pages/support/contact_support.dart';
import 'package:brainworld/pages/user/bookmarks_page.dart';
import 'package:brainworld/pages/user/change_password.dart';
import 'package:brainworld/pages/user/creators_profile.dart';
import 'package:brainworld/pages/user/edit_profile.dart';
import 'package:brainworld/pages/wallet/user_wallet.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});
  List settingsList = [
    {
      'heading': "Account",
      'items': [
        {
          'leading': "assets/svg/profileicon.svg",
          'title': "Your Profile",
          'onClick': () => {Get.to(EditProfile())}
        },
        {
          'leading': IconlyBold.user_2,
          'title': "Creators Profile",
          'onClick': () async {
            var userFromStorage = await AuthService().getuserFromStorage();
            Get.to(CreatorsProfile(
              user_id: userFromStorage!.id,
            ));
          }
        },
        {
          'leading': IconlyBold.bookmark,
          'title': "My Book Marks",
          'onClick': () => {Get.to(BookMarksPage())}
        }
      ],
    },
    {
      'heading': "Finances",
      'items': [
        {
          'leading': IconlyBold.wallet,
          'title': "My Wallet",
          'onClick': () => {Get.to(UserWallet())}
        },
        {
          'leading': IconlyBold.activity,
          'title': "Earnings & Withdrawal",
          'comingsoon': true,
          'onClick': () => {}
        },
      ],
    },
    {
      'heading': "Security",
      'items': [
        {
          'leading': Icons.lock_reset_rounded,
          'title': "Change Password",
          'onClick': () => {Get.to(ChangePassword())}
        },
        {
          'leading': Icons.security,
          'title': "Two Factor Authentication",
          'comingsoon': true,
          'onClick': () => {}
        },
      ],
    },
    {
      'heading': "Others",
      'items': [
        {
          'leading': IconlyLight.user_1,
          'title': "Contact Support",
          'onClick': () => {Get.to(ContactSupport())}
        },
        {
          'leading': IconlyBold.discovery,
          'title': "Theme Mode",
          'comingsoon': true,
          'onClick': () => {}
        },
      ],
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: MyAppMenuBar(title: 'More'),
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ...settingsList
                .map((item) => buildSettingsGroup(
                    heading: item['heading'], items: item['items']))
                .toList(),
            Constants.topMargin(20),
            MyButton(
              placeHolder: 'Logout',
              isOval: true,
              withBorder: true,
              widthRatio: 0.4,
              height: 50,
              isGradientButton: true,
              gradientColors: myOrangeGradientTransparent,
              pressed: () async {
                var response = await AuthService().logout();
                MyNavigate.navigatepushuntil(Login(), context);
              },
            ),
            Constants.topMargin(20),
          ],
        ),
      )),
    );
  }

  Widget buildSettingsGroup({heading, items = const []}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Constants.topMargin(7),
        Constants.myText(heading ?? 'No', type: 'Normal', color: Colors.grey),
        Constants.topMargin(7),
        Container(
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
              color: white,
              boxShadow: Constants.myBoxShadow,
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              ...items
                  .map(
                    (listItem) => ListTile(
                      onTap: listItem['onClick'],
                      leading: RadiantGradientMask(
                        child: listItem['leading'] is String
                            ? SvgPicture.asset(
                                listItem['leading'] ??
                                    'assets/svg/profileicon.svg',
                                height: 12)
                            : Icon(
                                listItem["leading"],
                                size: 14,
                              ),
                      ),
                      title: Constants.myText(listItem['title']),
                      trailing: listItem['comingsoon'] == true
                          ? Constants.statusText('Coming Soon',
                              isCircular: false)
                          : null,
                    ),
                  )
                  .toList()
            ],
          ),
        )
      ],
    );
  }
}
