// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'قالب فلاتر';

  @override
  String welcomeUser(Object username) {
    return 'مرحباً، $username';
  }

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signup => 'تسجيل حساب جديد';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get noNetwork => 'لا يوجد اتصال بالشبكة';

  @override
  String get noInternet => 'متصل، لكن لا يوجد وصول للإنترنت';

  @override
  String get language => 'العربية';

  @override
  String get showToast => 'عرض رسالة';
}
