import 'package:brainworld/components/atm_card_widget.dart';
import 'package:brainworld/components/drawer.dart';
import 'package:brainworld/components/my_button.dart';
import 'package:brainworld/components/my_text_field.dart';
import 'package:brainworld/components/normal_curve_container.dart';
import 'package:brainworld/components/utilities_widgets/loading.dart';
import 'package:brainworld/components/utilities_widgets/my_navigate.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/pages/checkout/checkout_summary.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:brainworld/services/cart_service.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dart:math';
import 'package:provider/provider.dart';

class Checkout extends StatefulWidget {
  const Checkout({
    Key? key,
  }) : super(key: key);

  @override
  _CheckoutState createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  final CartService cartController = Get.find();
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String phone = '';
  String address = '';
  bool autovalidate = false;
  String error = '';

  @override
  void initState() {
    // userData = null;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      body: SafeArea(
        child: FutureBuilder<User?>(
            future: AuthService().getuserFromStorage(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Loading();
              }
              var user = snapshot.data!;
              return SingleChildScrollView(
                child: Column(
                  children: [
                    NormalCurveContainer(
                        pagetitle: 'CHECKOUT',
                        size: size(context),
                        height: size(context).height * 0.43,
                        container_radius: 140,
                        widget: AtmCard(
                            cartController: cartController, user: user)),
                    Form(
                      key: _formKey,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 10.0, top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Email',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.left,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            MyTextField(
                              hintText: 'Enter your email',
                              initiaiValue: user.email,
                              autovalidate: true,
                              keyboardType: TextInputType.emailAddress,
                              validator: MultiValidator([
                                RequiredValidator(errorText: 'Required'),
                                EmailValidator(errorText: "Enter a Valid Email")
                              ]),
                              onChanged: (val) {
                                setState(() => phone = val);
                              },
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              'Phone',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.left,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            MyTextField(
                              autovalidate: true,
                              hintText: 'Enter your phone number',
                              isNumberOnly: true,
                              keyboardType: TextInputType.number,
                              initiaiValue: user.phone,
                              validator: MultiValidator([
                                RequiredValidator(errorText: 'Required'),
                                MinLengthValidator(11,
                                    errorText: 'Enter correct phone number')
                              ]),
                              onChanged: (val) {
                                setState(() => phone = val);
                              },
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              'Address',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.left,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            MyTextField(
                              hintText: 'Enter your address',
                              autovalidate: true,
                              initiaiValue: 'test address',
                              onChanged: (val) {
                                if (mounted) {
                                  setState(() => address = val);
                                }
                              },
                              validator: RequiredValidator(
                                  errorText: 'Address is required'),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Center(
                              child: MyButton(
                                isGradientButton: true,
                                gradientColors: myblueGradient,
                                placeHolder: 'Continue',
                                pressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    // MyNavigate.navigatejustpush(
                                    //     CheckoutSummary(
                                    //       phone: phone,
                                    //       address: address,
                                    //     ),
                                    //     context);
                                  }
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              );
            }),
      ),
    );
  }
}
