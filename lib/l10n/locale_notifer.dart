import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/storage/storage_keys.dart';
import 'package:flutter_template/core/storage/storage_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

class LocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() {
    final savedCode = ref
        .read(localStorageProvider)
        .get<String>(StorageKeys.locale);
    if (savedCode == null || savedCode.isEmpty) {
      return null; // Follow device/system locale
    }
    return Locale(savedCode);
  }

  /// Pass `null` to reset back to the system locale.
  Future<void> setLocale(Locale? locale) async {
    state = locale;
    final storage = ref.read(localStorageProvider);

    // Delete the stored locale value if null
    if (locale == null) {
      await storage.delete(StorageKeys.locale);
      // Else Save the new locale value
    } else {
      await storage.put(StorageKeys.locale, locale.languageCode);
    }
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);

// Shorthand for accessing translations: `context.l10n.login`
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
