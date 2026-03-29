import 'package:flutter/material.dart';

import 'colors.dart';

class AppThemes {
  // Light theme — mint/green accents like your design
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    iconTheme: IconThemeData(color: Others.iconColor),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: Colors.black),
      bodySmall: TextStyle(color: Colors.black),
      bodyLarge: TextStyle(color: Others.titles),
      headlineLarge: TextStyle(color:  Others.titles,fontSize: 30,
          fontWeight: FontWeight.bold,),
      headlineMedium: TextStyle(color: Colors.black),
      headlineSmall: TextStyle(color: Others.secondaryTexts),
      displaySmall: TextStyle(color: Others.secondaryTexts),
      displayMedium: TextStyle(color: Colors.black),
      displayLarge: TextStyle(color:  Others.titles),
      labelLarge: TextStyle(color:  Others.titles),
      labelMedium: TextStyle(color: Colors.black),
      labelSmall: TextStyle(color: Others.secondaryTexts),
      titleLarge: TextStyle(color:  Others.titles),
      titleMedium: TextStyle(color: Colors.black),
      titleSmall: TextStyle(color: Others.secondaryTexts),
    ),
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Primary.primary,
    colorScheme: ColorScheme.fromSeed(seedColor: Primary.primary),
    appBarTheme:  AppBarTheme(
      backgroundColor:  Primary.primary,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Primary.primary,
      unselectedItemColor: Colors.grey,
    ),
  );

  // Dark theme — deep teal background similar to your image
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    iconTheme: IconThemeData(color: Colors.black),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: Colors.white),
      bodySmall: TextStyle(color: Colors.black),
      bodyLarge: TextStyle(color: Colors.white),
      headlineLarge: TextStyle(color: Colors.white,fontSize: 30,
        fontWeight: FontWeight.bold,),
      headlineMedium: TextStyle(color: Colors.white),
      headlineSmall: TextStyle(color: Colors.white),
      displaySmall: TextStyle(color: Colors.white),
      displayMedium: TextStyle(color: Colors.white),
      displayLarge: TextStyle(color: Colors.white),
      labelLarge: TextStyle(color: Colors.white),
      labelMedium: TextStyle(color: Colors.white),
      labelSmall: TextStyle(color: Colors.white),
      titleLarge: TextStyle(color: Colors.white),
      titleMedium: TextStyle(color: Colors.white),
      titleSmall: TextStyle(color: Colors.white),
    ),
    scaffoldBackgroundColor:Colors.black,//   Color(0xFF072E2B),
    primaryColor:  Primary.primary,
    colorScheme: ColorScheme.fromSeed(
      seedColor:  Primary.primary,
      brightness: Brightness.dark,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor:  Primary.primary,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor:Colors.black,// Color(0xFF072E2B),
      selectedItemColor:  Primary.primary,
      unselectedItemColor: Colors.grey,
    ),
  );
}
