import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/components/utilities_widgets/radial-gradient.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/pages/auth_screens/login.dart';
import 'package:brainworld/pages/support/contact_support.dart';
import 'package:brainworld/pages/user/edit_profile.dart';
import 'package:brainworld/pages/wallet/user_wallet.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

class ContactSupport extends StatelessWidget {
  ContactSupport({super.key});
  List settingsList = [
    {
      'heading': "Customer Support",
      'items': [
        {
          'leading': IconlyBold.calling,
          'title': "Contact Number",
          'subTitle': "(+234) 81373293232",
          'onClick': () => {Get.to(EditProfile())}
        },
        {
          'leading': Icons.email_rounded,
          'title': "Email Address",
          'subTitle': "support@brainworldinc.com",
          'onClick': () => {Get.to(EditProfile())}
        }
      ],
    },
    {
      'heading': "Social Media",
      'items': [
        {
          'leading': 'assets/svg/whatsapp.svg',
          'title': "Whatsapp",
          'subTitle': "(+234) 81373293232",
          'onClick': () => {Get.to(UserWallet())}
        },
        {
          'leading': Icons.public,
          'title': "Website",
          'subTitle': "www.brainworldinc.com",
          'onClick': () => {}
        },
      ],
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: MyAppMenuBar(
        title: 'Contact Us',
        isBackButton: true,
        showRightIcons: false,
      ),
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
            Image.asset(
              'assets/images/brainworld-logo.png',
              height: 75,
              width: 75,
              color: iconsColor,
            ),
            Constants.myText('since 2021', color: Colors.grey),
            Constants.myText(
                '© ${DateTime.now().year} The World Tech Lumanries LTD. All Rights Reserved',
                color: Colors.grey),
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
                      subtitle: listItem['subTitle'] != null
                          ? Constants.myText(listItem['subTitle'],
                              color: Colors.grey[600])
                          : null,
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
