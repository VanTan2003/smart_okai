import 'package:flutter/material.dart';

class TColors {
  TColors._();
  // Dashboard Specific Colors
  static const Color dashboardAppbarBackground = Color(0xFF4b68ff);
  //app color
  static const Color primary= Color(0xFF4b68ff);
  static const Color secondary= Color(0xFFFFF24B);
  static const Color accent= Color(0xFFb0c7ff);
  //gradient
  static const Gradient linerGradient= LinearGradient(
    begin: Alignment(0.0, 0.0), 
    end: Alignment(0.707, -0.070),
    colors: [
      Color(0xffff9a9e),
      Color(0xfffad0c4),
      Color(0xfffad0c4)
  ],
  );
  //text color
  static const Color textPrimary= Color(0xFF333333);
  static const Color textSecondary= Color(0xFF6C7670);
  static const Color textWhite= Colors.white;
  //backgroud color
  static const Color light= Colors.white;
  static const Color dark= Colors.black;
  static const Color primaryBackgruond=Color(0xFFF3F5FF);
  //background container color
  static const Color lightContainer=Color(0xFFF6F6F6);
  static  Color darkContainer= Colors.white.withOpacity(0.1);
  //button colors
  static const Color buttonPrimary=Color(0xFF4b68ff);
  static const Color buttonSecondary=Color(0xFF6C757D);
  static const Color buttonDisabled=Color(0xFFC4C4C4);
  //border colors
  static const Color borderPrimary=Color(0xFFD9D9D9);
  static const Color borderSecondary=Color(0xFFE6E6E6);
  //error and vaidation colors
  static const Color error=Color(0xFFD32F2F);
  static const Color success=Color(0xFF388E3C);
  static const Color warning=Color(0xFFF57C00);
  static const Color info=Color(0xFF1976D2);
  //neutral shades
  static const Color black=Color(0xFF232323);
  static const Color darkerGrey=Color(0xFF4F4F4F);
  static const Color darkGrey=Color(0xFF939393);
  static const Color grey=Color(0xFFE0E0E0);
  static const Color softGrey=Color(0xFFF4F4F4);
  static const Color lightGrey=Color(0xFFF9F9F9);
  static const Color white=Color(0xFFFFFFFF);
  static const Color primaryBlue = Color(0xFF4C6EF5);
  static const Color primaryPurple = Color(0xFF9775FA);
  static const Color secondaryBlue = Color(0xFF339AF0);
  static const Color accentGreen = Color(0xFF20C997);
  static const Color accentOrange = Color(0xFFFF8A4C);
  static const Color accentRed = Color(0xFFFF6B6B);
  static const Color lightBackground = Color(0xFFF8FAFF);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color successColor = Color(0xFF20C997);
  static const Color warningColor = Color(0xFFFF8A4C);
  static const Color errorColor = Color(0xFFFF6B6B);

}