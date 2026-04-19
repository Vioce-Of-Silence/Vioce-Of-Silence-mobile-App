import 'package:flutter/material.dart';
import 'package:voice_of_silence/core/resources/color_manager.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.green,
    scaffoldBackgroundColor: Colors.white,

    appBarTheme:  AppBarTheme(
      backgroundColor: ColorManager.darkGreen,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),

    bottomNavigationBarTheme:  BottomNavigationBarThemeData(
      backgroundColor: ColorManager.darkGreen,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,

    appBarTheme:  AppBarTheme(
      backgroundColor: ColorManager.black,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),

    bottomNavigationBarTheme:  BottomNavigationBarThemeData(
      backgroundColor: ColorManager.black,
      selectedItemColor: ColorManager.darkGreen,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
    ),
  );
}
