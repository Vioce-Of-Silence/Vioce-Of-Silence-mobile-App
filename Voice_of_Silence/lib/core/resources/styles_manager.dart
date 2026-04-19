import 'package:flutter/material.dart';

import 'color_manager.dart';
import 'font_wieght_helper.dart';

TextStyle _getTextStyle(double fontSize, FontWeight fontWeight, Color color) {
  return TextStyle(
      fontSize: fontSize,
      //fontFamily: FontConstants.fontFamily,
      color: color,
      fontWeight: fontWeight);
}

// regular style

TextStyle getLightStyle(
    {double fontSize = FontSizeF.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightHelper.light, color);
}

// regular style

TextStyle getRegularStyle(
    {double fontSize = FontSizeF.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightHelper.regular, color);
}

// medium style

TextStyle getMediumStyle(
    {double fontSize = FontSizeF.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightHelper.medium, color);
}

// bold style

TextStyle getBoldStyle({double fontSize = FontSizeF.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightHelper.bold, color);
}

// semibold style

TextStyle getSemiBoldStyle(
    {double fontSize = FontSizeF.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightHelper.semiBold, color );
}

TextStyle getTextWithLine() {
  return TextStyle(
    color: ColorManager.primary,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    decoration: TextDecoration.lineThrough,
    decorationColor: ColorManager.primary,
  );
}

