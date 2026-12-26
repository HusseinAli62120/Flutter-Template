import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/constants/enums/role.dart';
import 'package:flutter_template/core/storage/storage_keys.dart';
import 'package:flutter_template/core/storage/storage_providers.dart';
import 'package:flutter_template/models/auth.dart';

class AuthNotifier extends Notifier<Auth?> {
  @override
  Auth? build() {
    // RequireAuth will set this to the user value if present , otherwise it will be null
    return null;
  }

  Future<void> setAuth({
    required Map<String, dynamic> user,
    required String accessToken,
    required String refreshToken,
  }) async {
    // Set refresh token
    await ref
        .read(secureStorageProvider)
        .write(StorageKeys.refreshToken, refreshToken);

    state = Auth(
      id: user["id"],
      userName: user["userName"],
      role: Role.values.byName(user["role"]),
      accessToken: accessToken,
    );
  }

  Future<void> setAccessToken(String accessToken) async {
    state = state?.copyWith(accessToken: accessToken);
  }

  Future<void> logout() async {
    // Clear refresh token
    await ref.read(secureStorageProvider).delete(StorageKeys.refreshToken);
    state = null;
  }
}

// Return an async provider of the AuthNotifier
final authProvider = NotifierProvider<AuthNotifier, Auth?>(AuthNotifier.new);
