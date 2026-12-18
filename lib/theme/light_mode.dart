import 'package:material_ui/material_ui.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    brightness: Brightness.light,
    primary: Colors.white,
    onPrimary: Colors.black,
  ),

  filledButtonTheme: FilledButtonThemeData(
    style: ButtonStyle(
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
  ),

  // Change colors as you like
  dialogTheme: DialogThemeData(
    backgroundColor: Colors.white,

    titleTextStyle: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    ),

    contentTextStyle: TextStyle(color: Colors.grey.shade700, fontSize: 14),
  ),

  // Change the colors as you see fit
  timePickerTheme: TimePickerThemeData(
    confirmButtonStyle: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.greenAccent),
      foregroundColor: WidgetStatePropertyAll(Colors.white),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    cancelButtonStyle: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.redAccent),
      foregroundColor: WidgetStatePropertyAll(Colors.white),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    helpTextStyle: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    ),

    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

    // Dial settings
    dialHandColor: Colors.greenAccent,
    dialBackgroundColor: Colors.grey.shade200,

    // Day period
    hourMinuteShape: RoundedRectangleBorder(
      side: BorderSide(color: Colors.grey.shade200),
      borderRadius: BorderRadius.circular(10),
    ),
    dayPeriodColor: Colors.black,

    dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.white;
      }
      return Colors.black;
    }),
    dayPeriodBorderSide: BorderSide(color: Colors.grey.shade200),
  ),

  // You can change the colors as you see fit
  datePickerTheme: DatePickerThemeData(
    confirmButtonStyle: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.greenAccent),
      foregroundColor: WidgetStatePropertyAll(Colors.white),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    cancelButtonStyle: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.redAccent),
      foregroundColor: WidgetStatePropertyAll(Colors.white),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    headerHelpStyle: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    ),

    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

    // Day settings
    dayBackgroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.black;
      } else {
        return Colors.white;
      }
    }),
    dayForegroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.white;
      }
      return Colors.black;
    }),

    dayStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),

    // Today's settings
    todayBackgroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.black;
      }
      return Colors.white;
    }),

    todayForegroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.white;
      }
      return Colors.green;
    }),
    todayBorder: BorderSide(style: BorderStyle.none),
  ),
);
