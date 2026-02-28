import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF007A92);
  static const Color secondary = Color.fromARGB(255, 1, 147, 176);
  static const Color scaffoldBackgroundLight = Color(0xFFF7F7F7);
  static const Color scaffoldBackgroundDark = Color.fromARGB(255, 31, 31, 31);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color buttonColor = Color(0xFFFFFFFF);
  static const Color buttonTextColor = Color(0xFF000000);

  // Off White

  static const Color tertiary = Color.fromARGB(
    255,
    8,
    150,
    194,
  ); // Teal for Skin Care
  static const Color third = Color(0xFFF2F7FB);
  static const Color quaternary = Colors.orange; // Orange for Health Tips
  // Background Colors
  static const Color cardBackground = Colors.white;

  // Text Colors
  static const Color textPrimary = Color(0xFF202020);
  static const Color textSecondary = Color(0xFFD2D2D2) ;

  static const List<Color> primaryGradient = [
    Color(0xFF005F73),
    Color(0xFF3F8EFC),
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFF005F73),
    Color.fromARGB(255, 145, 196, 229),
  ];

  static const List<Color> lightGradient = [
    Color.fromARGB(255, 55, 160, 230),
    Color(0xFFF0F9FF),
  ];

  static const List<Color> medicalGradient = [
    Color(0xFF3F8EFC), // Azure Blue
    Color.fromARGB(255, 37, 122, 191), // Mid Blue (بين الأزرقين)
    // Color(0xFF005F73), // Deep Teal
  ];

  // Status Colors
  static const Color success = Color(0xFF28A745);
  static const Color error = Color(0xFFDC3545);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF17A2B8);
  static const Color shadow = Color(0xFF000000);
  static const Color shadowLight = Color(0xFF000000);

  // Border Colors
  static const Color border = Color.fromARGB(255, 202, 202, 202);
  static const Color divider = Color.fromARGB(34, 225, 225, 225);
  static const Color grey = Colors.grey;

  // Rating Colors
  static const Color starActive = Color(0xFFFFBC57);
  static const Color starInactive = Color(0xFFD1D1D1);

  // Shimmer Colors
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  static Color getContainerBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey[800]! // لون داكن للوضع الليلي
        : Colors.grey[100]!; // لون فاتح للوضع النهاري
  }
}
