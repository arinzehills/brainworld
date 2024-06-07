import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/constants/consts.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/wallet/fund_wallet.dart';
import 'package:brainworld/services/cart_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletCard extends StatelessWidget {
  var cartTotal;

  WalletCard({
    Key? key,
    this.cartTotal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 18.0, right: 18),
      child: Container(
        height: size(context).height * 0.26,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            boxShadow: [
              BoxShadow(
                color: myhomepageLightBlue.withOpacity(0.9),
                // spreadRadius: 5,
                blurRadius: 10,
                offset: Offset(0, 5), // changes position of shadow
              ),
            ],
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [myhomepageBlue, myhomepageLightBlue])),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ImageIcon(
                    AssetImage('assets/images/visa.png'),
                    size: 60,
                    color: Colors.white,
                  ),
                  Constants.myText('Arinze Chris', color: white, type: 'Normal')
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Constants.myText('N1000.00',
                          color: white, type: 'Medium'),
                      Constants.myText('Available Balance', color: white),
                    ],
                  ),
                  MyButton(
                    placeHolder: 'Fund',
                    pressed: () {
                      Get.to(FundWallet());
                    },
                    widthRatio: 0.34,
                    height: 45,
                    isOval: true,
                    child: Icon(Icons.add_card_outlined),
                    color: white.withOpacity(0.3),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
