import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color black = Color(0xFF000000);
  static const Color neonYellow = Color(0xFFD8FD33);
  static const Color lightGray = Color(0xFFEFEFEF);
  static const Color lighterGray = Color(0xFFF6F6F6);
  static const Color white = Color(0xFFFFFFFF);
}

final ThemeData appTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.neonYellow,
  scaffoldBackgroundColor: AppColors.white,
  textTheme: GoogleFonts.interTextTheme(),
  fontFamily: null, // google_fonts handles font
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.neonYellow,
    onPrimary: AppColors.black,
    secondary: AppColors.black,
    onSecondary: AppColors.white,
    error: Colors.red,
    onError: AppColors.white,
    background: AppColors.white,
    onBackground: AppColors.black,
    surface: AppColors.lighterGray,
    onSurface: AppColors.black,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.white,
    foregroundColor: AppColors.black,
    elevation: 0,
    iconTheme: const IconThemeData(color: AppColors.black),
    titleTextStyle: GoogleFonts.inter(
      color: AppColors.black,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    ),
  ),
  cardColor: AppColors.lightGray,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.neonYellow,
      foregroundColor: AppColors.black,
      textStyle: GoogleFonts.inter(fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 0,
    ),
  ),
  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: AppColors.lighterGray,
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.lightGray),
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.neonYellow, width: 2),
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ),
    labelStyle: TextStyle(color: AppColors.black),
  ),
);
