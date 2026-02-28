import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'custom_themes/appbar_theme.dart';
import 'custom_themes/bottom_sheet_theme.dart';
import 'custom_themes/checkbox_theme.dart';
import 'custom_themes/chip_theme.dart';
import 'custom_themes/elevated_button_theme.dart';
import 'custom_themes/outline_button_theme.dart';
import 'custom_themes/text_field_theme.dart';

class AppTheme {
  AppTheme._();

  static TextTheme textTheme = TextTheme(
    displayLarge: const TextStyle().copyWith(fontSize: 57, fontWeight: FontWeight.w400),
    displayMedium: const TextStyle().copyWith(fontSize: 45, fontWeight: FontWeight.w400),
    displaySmall: const TextStyle().copyWith(fontSize: 36, fontWeight: FontWeight.w400),
    headlineLarge: const TextStyle().copyWith(fontSize: 32, fontWeight: FontWeight.w400),
    headlineMedium: const TextStyle().copyWith(fontSize: 28, fontWeight: FontWeight.w400),
    headlineSmall: const TextStyle().copyWith(fontSize: 24, fontWeight: FontWeight.w400),
    titleLarge: const TextStyle().copyWith(fontSize: 22, fontWeight: FontWeight.w500),
    titleMedium: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w500),
    titleSmall: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500),
    bodyLarge: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w400),
    bodySmall: const TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.w400),
    labelLarge: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500),
    labelMedium: const TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.w500),
    labelSmall: const TextStyle().copyWith(fontSize: 11, fontWeight: FontWeight.w500),
  ).apply(fontFamily: 'Cairo');

  static ThemeData lightTheme = ThemeData(
  secondaryHeaderColor: Colors.black,
    useMaterial3: true,
    fontFamily: 'Cairo',
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundLight,
    textTheme: textTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
    chipTheme: TChipTheme.lightChipTheme,
    inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: TOutlinedButtonTheme.lightOutlinedButtonTheme,
    ),
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: Colors.white,

      error: AppColors.error,
    ),
    cardColor: Colors.white,
    shadowColor: Colors.grey.withValues(alpha: 0.5),
    dividerColor: Colors.grey.shade400,
    cardTheme: CardThemeData(
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: 0.5),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    extensions: [CustomColors.light],
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Cairo',
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundDark,
    textTheme: textTheme,
    elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    checkboxTheme: TCheckboxTheme.darkCheckboxTheme,
    chipTheme: TChipTheme.darkChipTheme,
    inputDecorationTheme: TTextFormFieldTheme.darkInputDecorationTheme,
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: TOutlinedButtonTheme.darkOutlinedButtonTheme,
    ),
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: Color(0xFF2A2A2A),

      error: AppColors.error,
    ),
    cardColor: const Color(0xFF2A2A2A),
    shadowColor: Colors.black.withValues(alpha: 0.3),
    dividerColor: Colors.grey.shade800,
    cardTheme: const CardThemeData(
      elevation: 8,
      shadowColor: Colors.black,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    extensions: [CustomColors.dark],
  );
}




class CustomColors extends ThemeExtension<CustomColors> {
  final Color cardHeaderBg;
  final Color cardContentBg;
  final Color textPrimary;
  final Color textSecondary;
  final Color timeContainerBg;
  final Color timeContainerBorder;

  CustomColors({
    required this.cardHeaderBg,
    required this.cardContentBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.timeContainerBg,
    required this.timeContainerBorder,
  });

  static final light = CustomColors(
    cardHeaderBg: AppColors.primary.withValues(alpha: 0.04),
    cardContentBg: Colors.white,
    textPrimary: Colors.black87,
    textSecondary: Colors.black54,
    timeContainerBg: Colors.grey.shade50,
    timeContainerBorder: Colors.grey.shade200,
  );

  static final dark = CustomColors(
    cardHeaderBg: AppColors.primary.withValues(alpha: 0.15),
    cardContentBg: const Color(0xFF2A2A2A),
    textPrimary: Colors.white,
    textSecondary: Colors.white70,
    timeContainerBg: const Color(0xFF353535),
    timeContainerBorder: Colors.grey.shade800,
  );

  @override
  ThemeExtension<CustomColors> copyWith({
    Color? cardHeaderBg,
    Color? cardContentBg,
    Color? textPrimary,
    Color? textSecondary,
    Color? timeContainerBg,
    Color? timeContainerBorder,
  }) {
    return CustomColors(
      cardHeaderBg: cardHeaderBg ?? this.cardHeaderBg,
      cardContentBg: cardContentBg ?? this.cardContentBg,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      timeContainerBg: timeContainerBg ?? this.timeContainerBg,
      timeContainerBorder: timeContainerBorder ?? this.timeContainerBorder,
    );
  }

  @override
  ThemeExtension<CustomColors> lerp(
    ThemeExtension<CustomColors>? other,
    double t,
  ) {
    if (other is! CustomColors) {
      return this;
    }
    return CustomColors(
      cardHeaderBg: Color.lerp(cardHeaderBg, other.cardHeaderBg, t)!,
      cardContentBg: Color.lerp(cardContentBg, other.cardContentBg, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      timeContainerBg: Color.lerp(timeContainerBg, other.timeContainerBg, t)!,
      timeContainerBorder:
          Color.lerp(timeContainerBorder, other.timeContainerBorder, t)!,
    );
  }
}
