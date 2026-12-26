import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/network/network_watchdog.dart';
import 'package:flutter_template/core/router/app_router.dart';
import 'package:flutter_template/core/storage/local_storage_service.dart';
import 'package:flutter_template/core/storage/storage_providers.dart';
import 'package:flutter_template/l10n/locale_notifer.dart';
import 'package:flutter_template/theme/dark_mode.dart';
import 'package:flutter_template/theme/light_mode.dart';
import 'package:flutter_template/theme/theme_notifier.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import 'l10n/app_localizations.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // Keep splash screen until app is ready
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  final LocalStorageService localStorage = LocalStorageService();
  await localStorage.init();

  // Remove splash screen once app is ready
  FlutterNativeSplash.remove();
  runApp(
    ProviderScope(
      // Override the default provider with the initialized localStorage instance
      overrides: [localStorageProvider.overrideWithValue(localStorage)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Router, locale & theme definitions
    final GoRouter router = ref.read(routerProvider);
    final ThemeMode themeMode = ref.watch(themeModeProvider);
    final Locale? locale = ref.watch(localeProvider);

    return ToastificationWrapper(
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: lightMode,
        darkTheme: darkMode,
        themeMode: themeMode,
        routerConfig: router,
        builder: (context, child) => NetworkWatchdog(child: child!),
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }
}
