import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'local_storage_service.dart';
import 'secure_storage_service.dart';

// Initializes the LocalStorageService so it can be used throughout the app (Does NOT hold state, just provides the service)
final localStorageProvider = Provider<LocalStorageService>((ref) {
  // Initilization is done in main()
  throw UnimplementedError('localStorageProvider must be overridden in main()');
});

// Initializes the SecureStorageService so it can be used throughout the app (Does NOT hold state, just provides the service)
final secureStorageProvider = Provider<SecureStorageService>((ref) {
  // Initilization is done whenever it is called, and even if it is called again, it will not create a new instance.
  return SecureStorageService();
});
