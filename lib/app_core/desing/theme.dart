import 'package:flutter/material.dart';
import 'colors.dart' show AppColors;

sealed class AppTheme {
  const AppTheme._();

  static ThemeData get mainTheme => _mainTheme;

  static final ThemeData _mainTheme = ThemeData(
    useMaterial3: true,
    splashColor: AppColors.main.background,
    scaffoldBackgroundColor: AppColors.main.background,
  );
}
