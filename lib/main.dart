import 'package:flutter_learn/core/storage/local_storage_service.dart';
import 'package:flutter_learn/pages/home/home.dart';
import 'package:flutter_learn/theme/dark_mode.dart';
import 'package:flutter_learn/theme/light_mode.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // Keep splash screen until app is ready
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  final localStorageService = LocalStorageService();
  await localStorageService.init();

  // Remove splash screen once app is ready
  FlutterNativeSplash.remove();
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
