import 'package:flutter/material.dart';

/// App color palette
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF1976D2);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color primaryLight = Color(0xFF42A5F5);

  // Secondary Colors
  static const Color secondary = Color(0xFF00ACC1);
  static const Color secondaryDark = Color(0xFF00838F);
  static const Color secondaryLight = Color(0xFF26C6DA);

  // Neutral Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF424242);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // Border & Divider
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFBDBDBD);

  // Additional
  static const Color shadow = Color(0x1F000000);
  static const Color overlay = Color(0x80000000);

  // Dark Mode Colors
  static const Color darkBackground = Color(0xFF171717); // RGB(23, 23, 23)
  static const Color darkSurface = Color(0xFF1E293B); // Slate 800
  static const Color darkSurfaceLight = Color(0xFF334155); // Slate 700
  
  // Dark Mode Text Colors
  static const Color darkTextPrimary = Color(0xFFF1F5F9); // Slate 100
  static const Color darkTextSecondary = Color(0xFFCBD5E1); // Slate 300
  static const Color darkTextHint = Color(0xFF64748B); // Slate 500
  
  // Dark Mode Card Colors
  static const Color darkCard = Color(0xFF1E293B); // Slate 800
  static const Color darkCardElevated = Color(0xFF334155); // Slate 700
  
  // Dark Mode Border & Divider
  static const Color darkBorder = Color(0xFF334155); // Slate 700
  static const Color darkDivider = Color(0xFF475569); // Slate 600
}
