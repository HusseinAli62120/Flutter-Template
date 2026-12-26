import 'package:flutter_template/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

const AppColors _appColors = AppColors.dark;

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    brightness: Brightness.dark,
    primary: _appColors.background,
    onPrimary: _appColors.foreground,
  ),
);
