import 'package:flutter_template/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

const AppColors _appColors = AppColors.light;
ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    brightness: Brightness.light,
    primary: _appColors.background,
    onPrimary: _appColors.foreground,
  ),
);
