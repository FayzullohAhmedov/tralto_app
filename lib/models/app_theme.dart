import 'package:flutter/material.dart';

class AppTheme {
  static Color scaffold(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.black
        : Colors.white;
  }

  static Color container(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Color(0xFF3C3C3C)
        : Color(0xFFDBE1E7);
  }

  static Color titleText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
  }
}
