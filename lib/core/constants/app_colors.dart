import 'package:flutter/material.dart';

/// ReQstR Color Palette
/// Based on UI mockups analysis
class AppColors {
  // Primary Colors
  static const Color primaryTeal = Color(0xFF6BCCC4);
  static const Color darkTeal = Color(0xFF4A9B96);
  
  // Background Colors
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color white = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color darkGray = Color(0xFF333333);
  static const Color mediumGray = Color(0xFF999999);
  static const Color black = Color(0xFF000000);
  
  // Logo/Accent Colors
  static const Color logoRed = Color(0xFFFF6B6B);
  static const Color logoOrange = Color(0xFFFFA366);
  static const Color logoYellow = Color(0xFFFFE066);
  static const Color logoBlue = Color(0xFF66B3FF);
  static const Color logoGreen = Color(0xFF6BCCC4);
  
  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryTeal, darkTeal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Private constructor to prevent instantiation
  AppColors._();
}