import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_signup_ui/utilities/app_colors.dart';

class AppTextStyles {
  static TextStyle get interBlack13w400 => GoogleFonts.inter(
        color: AppColors.blackColor,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.normal,
        fontSize: 13.06,
      );

  static TextStyle get interBlack32Bold => GoogleFonts.inter(
        color: AppColors.blackColor,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.normal,
        fontSize: 32,
      );

  static TextStyle get interGrey12Medium => GoogleFonts.inter(
        color: AppColors.greyColor,
        fontWeight: FontWeight.w500,
        fontStyle: FontStyle.normal,
        fontSize: 12,
      );

  static TextStyle get plusJakartaSansGrey12Medium =>
      GoogleFonts.plusJakartaSans(
        color: AppColors.greyColor,
        fontWeight: FontWeight.w500,
        fontStyle: FontStyle.normal,
        fontSize: 12,
      );

  static TextStyle get interBlue12SemiBold => GoogleFonts.inter(
        color: AppColors.blueColor,
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.normal,
        fontSize: 12,
      );

  static TextStyle get interWhiteMedium => GoogleFonts.inter(
        color: AppColors.whiteColor,
        fontWeight: FontWeight.w500,
        fontStyle: FontStyle.normal,
        fontSize: 14,
      );

  static TextStyle get interSemiBoldBlackTextColor => GoogleFonts.inter(
        color: AppColors.blackTextColor,
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.normal,
        fontSize: 14,
      );
}
