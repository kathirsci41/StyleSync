import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF2563EB);
  static const Color secondary = Color(0xFFF59E0B);
  static const Color success = Color(0xFF059669);

  // Gradient colors
  static const Color gradientStart = Color(0xFFFF6B6B);
  static const Color gradientEnd = Color(0xFFFF8E53);

  // Neutral colors
  static const Color neutral50 = Color(0xFFF9FAFB);
  static const Color neutral100 = Color(0xFFF3F4F6);
  static const Color neutral200 = Color(0xFFE5E7EB);
  static const Color neutral300 = Color(0xFFD1D5DB);
  static const Color neutral400 = Color(0xFF9CA3AF);
  static const Color neutral500 = Color(0xFF6B7280);
  static const Color neutral600 = Color(0xFF4B5563);
  static const Color neutral700 = Color(0xFF374151);
  static const Color neutral800 = Color(0xFF1F2937);
  static const Color neutral900 = Color(0xFF111827);

  // Gradient definitions
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );

  static const LinearGradient primaryHoverGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF5252), Color(0xFFFF7043)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x1A2563EB),
      Color(0x1AF59E0B),
    ],
  );

  // Shadow definitions
  static BoxShadow cardShadow = BoxShadow(
    color: Colors.black.withOpacity(0.08),
    offset: const Offset(0, 2),
    blurRadius: 8,
    spreadRadius: 0,
  );

  static BoxShadow cardHoverShadow = BoxShadow(
    color: Colors.black.withOpacity(0.12),
    offset: const Offset(0, 4),
    blurRadius: 16,
    spreadRadius: 0,
  );
}