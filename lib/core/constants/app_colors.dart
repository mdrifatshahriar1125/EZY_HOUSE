import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primaryBlue = Color(0xFF5B5FEF);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color primaryYellow = Color(0xFFFFB800);
  static const Color accentOrange = Color(0xFFFF6B00);

  // Mint / Soft Green tones
  static const Color mintBg = Color(0xFFEFF8F4);
  static const Color mintLight = Color(0xFFE0F2EC);
  static const Color mintAccent = Color(0xFFB2DFDB);
  static const Color mintDark = Color(0xFF80CBC4);

  // Gradients
  static const Color gradientStart = Color(0xFF667EEA);
  static const Color gradientEnd = Color(0xFF764BA2);
  static const Color gradientBlueStart = Color(0xFF5B5FEF);
  static const Color gradientBlueEnd = Color(0xFF3B82F6);
  static const Color gradientMintStart = Color(0xFFE0F7FA);
  static const Color gradientMintEnd = Color(0xFFE8F5E9);

  // Glassmorphism
  static Color glassBg = Colors.white.withValues(alpha: 0.15);
  static Color glassBgLight = Colors.white.withValues(alpha: 0.25);
  static Color glassBorder = Colors.white.withValues(alpha: 0.2);
  static Color glassHighlight = Colors.white.withValues(alpha: 0.3);
  static Color glassShadow = Colors.black.withValues(alpha: 0.1);
  static Color glassDarkBg = Colors.black.withValues(alpha: 0.2);

  // Surface — mint-tinted backgrounds
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFEFF8F4);       // Light mint background
  static const Color surface = Color(0xFFFAFFFD);           // Very slight mint white
  static const Color surfaceLight = Color(0xFFF0F7F4);      // Mint-tinted light
  static const Color cardBg = Color(0xFFFCFFFE);            // Card background
  static const Color inputBg = Color(0xFFF0F5F3);           // Mint input bg

  // Text
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textPrimary = Color(0xFF2D2D3A);
  static const Color textSecondary = Color(0xFF9E9E9E);
  static const Color textHint = Color(0xFFBDBDBD);

  // Status
  static const Color success = Color(0xFF00C853);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFC107);

  // Misc
  static const Color divider = Color(0xFFE0E0E0);
  static const Color starYellow = Color(0xFFFFB800);
  static const Color discountBadge = Color(0xFFFFD700);

  // Common Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );

  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientBlueStart, gradientBlueEnd],
  );

  static const LinearGradient authGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryBlue, Color(0xFF4A4ED4)],
  );

  static const LinearGradient mintGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientMintStart, gradientMintEnd],
  );

  static LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.white.withValues(alpha: 0.15),
      Colors.white.withValues(alpha: 0.05),
    ],
  );
}
