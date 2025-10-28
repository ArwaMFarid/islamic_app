import 'package:flutter/material.dart';
import 'package:islamic_app/core/color/static_color.dart';

class TextStyles{
  static TextStyle largeTitelStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
      color: textColor,
      fontWeight: FontWeight.w900,
      fontSize: 24,
      fontFamily: "janna"
    );
  }
  static TextStyle mediumTitelStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w900,
        fontSize: 22,
        fontFamily: "janna"
    );
  }
  static TextStyle smallTitelStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w900,
        fontSize: 20,
        fontFamily: "janna"
    );
  }
  static TextStyle largeLabelStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w900,
        fontSize: 22,
        fontFamily: "janna"
    );
  }
  static TextStyle mediumLabelStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w900,
        fontSize: 20,
        fontFamily: "janna"
    );
  }
  static TextStyle smallLabelStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w900,
        fontSize: 18,
        fontFamily: "janna"
    );
  }
  static TextStyle largeBodyStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w500,
        fontSize: 16,
        fontFamily: "janna"
    );
  }
  static TextStyle mediumBodyStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w500,
        fontSize: 14,
        fontFamily: "janna"
    );
  }
  static TextStyle smallBodyStyle({Color textColor = StaticColor.gold}){
    return TextStyle(
        color: textColor,
        fontWeight: FontWeight.w500,
        fontSize: 12,
        fontFamily: "janna"
    );
  }
}