import 'package:flutter/material.dart';

Future<dynamic> showConfirmationModal({
  required BuildContext context,
  Color? bgColor,
  Color? titleColor,
  Color? contentColor,
  Color? actionsBgColor,
  Color? cancelButtonBgColor = Colors.grey,
  Color? cancelButtonTextColor = Colors.white,
  Color? submitButtonBgColor = Colors.red,
  Color? submitButtonTextColor = Colors.white,

  // Values
  required String title,
  required IconData icon,
  required String content,

  // Actions
  required String cancelBtnText,
  required String submitBtnText,

  required VoidCallback onCancel,
  required VoidCallback onSubmit,

  // Control
  bool barrierDismissible = true,
}) {
  return showDialog(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) {
      return AlertDialog(
        title: Row(
          spacing: 5,
          children: [
            Icon(icon, color: titleColor),
            Text(title),
          ],
        ),

        // Styling
        backgroundColor: bgColor,
        titleTextStyle: titleColor != null
            ? TextStyle(
                color: titleColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              )
            : null,
        contentTextStyle: contentColor != null
            ? TextStyle(color: contentColor, fontSize: 16)
            : null,

        titlePadding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        contentPadding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 8,
          bottom: 16,
        ),
        actionsPadding: EdgeInsets.all(0),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

        constraints: BoxConstraints(
          maxHeight: 400,
          minWidth: double.maxFinite,
          maxWidth: double.maxFinite,
        ),

        // Content
        content: Text(content),

        // Actions
        actions: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            decoration: BoxDecoration(
              color: actionsBgColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 5,
              children: [
                FilledButton(
                  onPressed: onCancel,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      cancelButtonBgColor,
                    ),
                    foregroundColor: WidgetStatePropertyAll(
                      cancelButtonTextColor,
                    ),
                  ),
                  child: Text(cancelBtnText),
                ),
                FilledButton(
                  onPressed: onSubmit,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      submitButtonBgColor,
                    ),
                    foregroundColor: WidgetStatePropertyAll(
                      submitButtonTextColor,
                    ),
                  ),
                  child: Text(submitBtnText),
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}
