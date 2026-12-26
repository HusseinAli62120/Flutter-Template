import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/storage/storage_keys.dart';
import 'package:flutter_template/core/storage/storage_providers.dart';
import 'package:material_ui/material_ui.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final saved = ref
        .read(localStorageProvider)
        .get<String>(StorageKeys.themeMode);
    return switch (saved) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setTheme(ThemeMode mode) async {
    state = mode;
    await ref.read(localStorageProvider).put(StorageKeys.themeMode, mode.name);
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
