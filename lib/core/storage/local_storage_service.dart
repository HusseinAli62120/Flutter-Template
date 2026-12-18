import 'package:hive_ce_flutter/hive_flutter.dart';

// Local storage instance & functions
class LocalStorageService {
  // Settings box (Theme, language, etc.)
  static const String _settingsBoxName = 'app_settings';

  late final Box<dynamic> _settingsBox;

  // Init Hive
  Future<void> init() async {
    await Hive.initFlutter();
    _settingsBox = await Hive.openBox<dynamic>(_settingsBoxName);
  }

  // Get value from storage
  T? get<T>(String key, {T? defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  Future<void> put(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  Future<void> delete(String key) async {
    await _settingsBox.delete(key);
  }

  Future<void> clear() async {
    await _settingsBox.clear();
  }

  // You can define other boxes here in the same fashion if need be
}
