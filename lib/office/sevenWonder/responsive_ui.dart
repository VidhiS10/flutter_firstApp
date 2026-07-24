import 'package:flutter/material.dart';

class ResponsiveHelper {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double textScaleFactor;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    textScaleFactor = screenWidth / 360;
  }

  static double wp(double percentage) {
    return screenWidth * (percentage / 100);
  }

  static double hp(double percentage) {
    return screenHeight * (percentage / 100);
  }

  static double responsiveText(double fontSize) {
    return fontSize * textScaleFactor;
  }

  static double responsivePadding(double padding) {
    return padding * textScaleFactor;
  }
}