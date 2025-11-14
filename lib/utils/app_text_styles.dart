import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  // Regular (400)
  static TextStyle regular({
    double fontSize = 14,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  // Light/Thin (300)
  static TextStyle light({
    double fontSize = 14,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: FontWeight.w300,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  // Bold (700)
  static TextStyle bold({
    double fontSize = 14,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  // ExtraBold (800)
  static TextStyle extraBold({
    double fontSize = 14,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }
}

