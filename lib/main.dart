import 'package:flutter_learn/pages/home/home.dart';
import 'package:flutter_learn/theme/dark_mode.dart';
import 'package:flutter_learn/theme/light_mode.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      darkTheme: darkMode,
      themeMode: ThemeMode.system,
      home: const Home(),
    );
  }
}
