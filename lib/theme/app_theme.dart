import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const darkGreen = Color(0xFF154212);
  static const lightGreen = Color(0xFFBCF0AE);
  static const cream = Color(0xFFFCF9F2);
  static const orange = Color(0xFFD2691E);
  static const greyText = Color(0xFF9A9797);
  static const logoText = Color(0xFF2D5A2D);
  static const offWhite = Color(0xFFFFFFFF);
  static const creamGreen = Color(0xFFF2F5EC);
  static const greybg = Color(0xFFF6F3EC);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.cream,
      fontFamily: GoogleFonts.lexend().fontFamily,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.darkGreen),
    );
  }
}
