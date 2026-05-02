import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color ink = Color(0xFF1A1A18);
  static const Color inkMid = Color(0xFF4A4A46);
  static const Color inkLight = Color(0xFF8A8A84);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF7F5F2);
  static const Color surface = Color(0xFFEFEFEB);
  static const Color border = Color(0xFFE2E0DA);
  static const Color blue = Color(0xFF1B62F0);
  static const Color blueLight = Color(0xFFE8EFFF);
  static const Color blueMid = Color(0xFF5A8AF5);
  static const Color green = Color(0xFF1A7A4A);
  static const Color greenLight = Color(0xFFE4F5EC);
  static const Color amber = Color(0xFFD97706);
  static const Color amberLight = Color(0xFFFEF3C7);
}

class AppTextStyles {
  static TextStyle display(BuildContext context) => GoogleFonts.fraunces(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
        height: 1.1,
        letterSpacing: -0.5,
      );

  static TextStyle displayLight(BuildContext context) => GoogleFonts.fraunces(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: AppColors.white,
        height: 1.1,
        letterSpacing: -0.5,
      );

  static TextStyle heading(BuildContext context) => GoogleFonts.dmSans(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
        height: 1.3,
      );

  static TextStyle body(BuildContext context) => GoogleFonts.dmSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.inkMid,
        height: 1.65,
      );

  static TextStyle caption(BuildContext context) => GoogleFonts.dmSans(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.inkLight,
        height: 1.5,
      );

  static TextStyle label(BuildContext context) => GoogleFonts.dmSans(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.inkLight,
        letterSpacing: 0.8,
      );
}
