import 'package:flutter_template/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void showToast({
  required String title,
  required String description,
  required ToastificationType type,
  Duration duration = const Duration(seconds: 3),
  ToastificationStyle? style,
}) {
  const AppColors appColors = AppColors.light;
  toastification.show(
    type: type,
    style: style ?? ToastificationStyle.minimal,
    autoCloseDuration: duration,
    title: Text(title),
    description: RichText(
      text: TextSpan(
        text: description,
        style: TextStyle(color: appColors.cardForeground),
      ),
    ),
    alignment: Alignment.topCenter,
    direction: TextDirection.ltr,
    animationDuration: const Duration(milliseconds: 300),
    animationBuilder: (context, animation, alignment, child) {
      return FadeTransition(opacity: animation, child: child);
    },
    icon: const Icon(Icons.check),
    showIcon: true, // show or hide the icon
    backgroundColor: appColors.card,
    foregroundColor: appColors.cardForeground,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [
      BoxShadow(
        color: Color(0x07000000),
        blurRadius: 16,
        offset: Offset(0, 16),
        spreadRadius: 0,
      ),
    ],
    showProgressBar: true,
    closeOnClick: true,
    dragToClose: true,
  );
}
