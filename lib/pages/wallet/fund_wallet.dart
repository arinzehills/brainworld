import 'package:brainworld/components/myappbar.dart';
import 'package:brainworld/components/no_items_widget.dart';
import 'package:flutter/material.dart';

class FundWallet extends StatelessWidget {
  const FundWallet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppMenuBar(
        title: 'Fund Wallet',
        isBackButton: true,
        showRightIcons: false,
      ),
      body: SafeArea(
        child: NoItemsWidget(
          isComingSoon: true,
        ),
      ),
    );
  }
}
