import 'package:e_commercy/core/styles/app_color.dart';
import 'package:e_commercy/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    primaryColor: AppColor.primaryColor,
    scaffoldBackgroundColor: AppColor.whiteColor,
    fontFamily: GoogleFonts.readexPro().fontFamily,
    textTheme: TextTheme(
      titleLarge: AppTextStyles.black32,
      titleMedium: AppTextStyles.grey16,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppColor.primaryColor,
      disabledColor: AppColor.greyColor,
    ),
  );
}
