import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/auth/auth_notifier.dart';
import 'package:flutter_template/core/router/app_router.dart';
import 'package:flutter_template/core/router/app_routes.dart';
import 'package:flutter_template/core/storage/secure_storage_service.dart';
import 'package:flutter_template/core/storage/storage_keys.dart';
import 'package:flutter_template/core/storage/storage_providers.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

// The require_auth logic
Future<String?> requireAuth(
  Ref ref,
  BuildContext context,
  RouterRefreshNotifier refreshNotifier,
  GoRouterState state,
) async {
  bool isLoggedIn = ref.read(authProvider) != null;
  final isAuthRoute = AppRoutes.authRoutes.contains(state.matchedLocation);

  // Logged out and heading to a protected route — try refreshing once
  if (!isLoggedIn && !isAuthRoute) {
    if (!refreshNotifier.didAttemptRefresh) {
      refreshNotifier.didAttemptRefresh = true;

      final SecureStorageService secureStorage = ref.read(
        secureStorageProvider,
      );

      final refreshToken = await secureStorage.read(StorageKeys.refreshToken);

      if (refreshToken != null && refreshToken.isNotEmpty) {
        // TODO: Call POST /refresh via Dio with `refreshToken`.
        // If valid: save new token & call ref.read(authProvider.notifier).setAuth(...)
        // If invalid/failed: delete refreshToken from secureStorage

        // Logged in is true when authProvider is not null
        isLoggedIn = ref.read(authProvider) != null;
      }
    }

    if (!isLoggedIn) {
      return AppRoutes.login;
    }
  }

  // Logged in, but trying to access auth routes, direct back to where they came from or home
  if (isLoggedIn && isAuthRoute) {
    final from = state.uri.queryParameters['from'];
    if (from != null &&
        from.startsWith('/') &&
        !AppRoutes.authRoutes.contains(Uri.parse(from).path)) {
      return from;
    }
    return AppRoutes.index;
  }

  return null;
}
