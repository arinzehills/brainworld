import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/pages/wallet/wallet_card.dart';
import 'package:flutter/material.dart';

class UserWallet extends StatefulWidget {
  const UserWallet({super.key});

  @override
  State<UserWallet> createState() => _UserWalletState();
}

class _UserWalletState extends State<UserWallet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
      children: [
        NormalCurveContainer(
            pagetitle: 'My Wallet',
            showBackButton: true,
            height: size(context).height * 0.44,
            container_radius: 160,
            widget: WalletCard(cartTotal: 0)),
      ],
    ));
  }
}
