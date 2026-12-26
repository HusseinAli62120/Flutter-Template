// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flutter Template';

  @override
  String welcomeUser(Object username) {
    return 'Welcome, $username';
  }

  @override
  String get login => 'Log In';

  @override
  String get signup => 'Sign Up';

  @override
  String get logout => 'Log Out';

  @override
  String get noNetwork => 'No network connection';

  @override
  String get noInternet => 'Connected, but no internet access';

  @override
  String get language => '';

  @override
  String get showToast => 'Show Toast';
}
