import 'package:flutter/material.dart';

class MyMargins {
  static Widget topMargin(double margin) {
    return Container(
      margin: EdgeInsets.only(top: margin),
    );
  }

  static Widget rightMargin(double margin) {
    return Container(
      margin: EdgeInsets.only(right: margin),
    );
  }
}
