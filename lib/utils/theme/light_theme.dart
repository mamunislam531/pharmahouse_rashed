import 'package:pharmahouse/utils/app_colors.dart';
import 'package:flutter/material.dart';

class LightThemes {
  static ThemeData light = ThemeData(
    /// Appbar Theme Data
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg1LightColor,
      iconTheme: IconThemeData(color: Colors.white),
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: TextStyle(color: AppColors.primaryLightColor, fontSize: 23),
    ),

    /// App Text Theme Data
    textTheme: const TextTheme().copyWith(
      displayLarge: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryLightColor,
      ),
      displaySmall: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryLightColor,
      ),
      displayMedium: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryLightColor,
      ),
      bodyLarge: const TextStyle(fontSize: 15, color: AppColors.textLightColor), // TextField Text
      bodySmall: const TextStyle(fontSize: 15, color: Colors.green),
      bodyMedium: const TextStyle(fontSize: 15, color: AppColors.textLightColor), // Normal text
      labelSmall: const TextStyle(fontSize: 8, color: AppColors.priceTextColor),
      labelMedium: const TextStyle(fontSize: 8, color: AppColors.textLightColor),
      labelLarge: const TextStyle(fontSize: 8, color: AppColors.primaryLightColor),
      titleMedium: const TextStyle(
        fontSize: 12,
        color: AppColors.textLightColor,
      ), // TextField Hint Text
      titleSmall: const TextStyle(fontSize: 2, color: Colors.grey),
      titleLarge: const TextStyle(fontSize: 2, color: AppColors.primaryLightColor),
      headlineSmall: const TextStyle(fontSize: 8, color: AppColors.bgLightColor),
      headlineMedium: const TextStyle(fontSize: 8, color: AppColors.textLightColor),
      headlineLarge: const TextStyle(fontSize: 8, color: AppColors.primaryLightColor),
    ),

    /// App  Others Theme Data
    primaryColor: AppColors.primaryLightColor,
    canvasColor: Colors.redAccent,
    scaffoldBackgroundColor: AppColors.bgLightColor,
    cardColor: AppColors.cardLightColor,
    drawerTheme: const DrawerThemeData(backgroundColor: AppColors.bgLightColor),
  );
}
