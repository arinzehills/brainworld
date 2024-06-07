import 'package:brainworld/components/atm_card_widget.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/utilities_widgets/gradient_text.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/cart_model.dart';
import 'package:brainworld/models/lab_intro_model.dart';
import 'package:brainworld/models/order_info.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/orders/orders.dart';
import 'package:brainworld/pages/upload/course/model/course.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/order_service.dart';
import 'package:flutter/material.dart';
import 'package:flutterwave_standard/core/flutterwave.dart';
import 'package:flutterwave_standard/models/requests/customer.dart';
import 'package:flutterwave_standard/models/requests/customizations.dart';
// import 'package:flutterwave/flutterwave.dart';
import 'package:get/get.dart';
import '../../components/bottomnavigation.dart';
import '../../services/cart_service.dart';

class CheckoutSummary extends StatefulWidget {
  CheckoutSummary({
    Key? key,
  }) : super(key: key);

  @override
  _CheckoutSummaryState createState() => _CheckoutSummaryState();
}

class _CheckoutSummaryState extends State<CheckoutSummary> {
  final CartService cartController = Get.find();
  bool orderStatus = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: FutureBuilder<User?>(
          future: AuthService().getuserFromStorage(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Loading();
            }
            var user = snapshot.data!;
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 22.0),
                child: Column(
                  children: [
                    NormalCurveContainer(
                      pagetitle: 'CHECKOUT SUMMARY',
                      height: size.height * 0.49,
                      container_radius: 140,
                      widget:
                          AtmCard(user: user, cartController: cartController),
                    ),
                    Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 10.0, top: 20),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                            boxShadow: [
                              BoxShadow(
                                color: myhomepageBlue.withOpacity(0.6),
                                // spreadRadius: 5,
                                blurRadius: 10,
                                offset:
                                    Offset(0, 5), // changes position of shadow
                              ),
                            ],
                            color: Colors.white,
                          ),
                          child: Column(
                            children: [
                              orderStatus == true
                                  ? orderSuccessWidget()
                                  : ListView.builder(
                                      // itemCount: info.toJson().length,
                                      itemCount:
                                          cartController.cartItems.length,
                                      shrinkWrap: true,
                                      padding: EdgeInsets.only(top: 16),
                                      physics: ScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        // print('oga ${info.toJson().length}');
                                        final courses = cartController
                                            .cartItems.keys
                                            .toList();
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                              top: 12.0, left: 20, right: 20),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    courses[index].title,
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Text(
                                                    'NGN : ${courses[index].price}',
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w300),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                              if (orderStatus == false)
                                Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 20, top: 20),
                                  child: Center(
                                    child: MyButton(
                                      isGradientButton: true,
                                      gradientColors:
                                          myOrangeGradientTransparent,
                                      widthRatio: 0.6,
                                      isOval: true,
                                      placeHolder: 'Pay ',
                                      // pressed: () {
                                      //   setState(() {
                                      //     orderStatus = !orderStatus;
                                      //   });
                                      // },
                                      pressed: _onPressed,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ))
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget orderSuccessWidget() {
    // return Text('Hey');
    return Padding(
      padding: const EdgeInsets.only(top: 12.0, left: 20, right: 20),
      child: Column(
        children: [
          Container(
            child: Column(
              children: [
                GradientText('Transaction successful',
                    style: TextStyle(fontSize: 17),
                    gradient: LinearGradient(
                        colors: [myhomepageBlue, myhomepageLightBlue])),
                Image.asset(
                  'assets/images/dullbaby.png',
                  height: 190,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 4.0, bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyButton(
                  placeHolder: 'Go to home',
                  isOval: true,
                  isGradientButton: true,
                  widthRatio: 0.37,
                  fontSize: 16,
                  gradientColors: myOrangeGradientTransparent,
                  pressed: () {
                    MyNavigate.navigatepushuntil(BottomNavigation(), context);
                  },
                ),
                MyButton(
                  placeHolder: 'Check orders',
                  gradientColors: myblueGradient,
                  isGradientButton: true,
                  isOval: true,
                  widthRatio: 0.4,
                  fontSize: 16,
                  pressed: () {
                    MyNavigate.navigateandreplace(Orders(), context);
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  _onPressed() {
    // this._handlePaymentInitialization();
    // print(object)
    // print(cartController.cartItems.keys.toList());
    final cartItem = cartController.cartItems.keys.toList();
    _handlePaymentInitialization();
    // OrderService.orderItems(cartItem, cartController.total);
  }

  _handlePaymentInitialization() async {
    // final cartItem = cartController.cartItems.keys.toList();
    // var res = await OrderService.orderItems(cartItem, cartController.total);

    // setState(() => {orderStatus = res['success']});

    final flutterwave = Flutterwave(
        paymentOptions: 'card',
        amount: "${int.parse(cartController.total) - 200}",
        currency: 'NGN',
        context: this.context,
        publicKey: "FLWPUBK_TEST-b6fec30caf684ee6845762074efb8ce3-X",
        customer: Customer(
            email: 'arinzehill@gmail.com',
            name: "Arinze",
            phoneNumber: '08192192112'),
        txRef: DateTime.now().toIso8601String(),
        isTestMode: true,
        customization: Customization(title: "Checkout"),
        redirectUrl: "https://buyenergyunits.com");
    final response = await flutterwave.charge();
    if (response != null) {
      print(response.status);
      // setState(() {
      //   loading = true;
      // });
      if (response.status == 'successful') {
        final cartItem = cartController.cartItems.keys.toList();
        var res = await OrderService.orderItems(cartItem, cartController.total);

        setState(() => {orderStatus = res['success']});
      }
    } else {
      Get.snackbar("No Response!", 'You cancelled the purchase');
    }
  }
}
