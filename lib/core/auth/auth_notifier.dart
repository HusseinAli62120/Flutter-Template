import 'dart:async';

import 'package:flutter_learn/core/constants/enums/role.dart';
import 'package:flutter_learn/core/storage/storage_keys.dart';
import 'package:flutter_learn/core/storage/storage_providers.dart';
import 'package:flutter_learn/models/auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthNotifier extends Notifier<Auth?> {
  @override
  Auth? build() {
    // RequireAuth will set this to the user value if present , otherwise it will be null
    return null;
  }

  Future<void> login({required Map<String, dynamic> user}) async {
    // Set refresh token
    await ref
        .read(secureStorageProvider)
        .write(StorageKeys.refreshToken, user["refreshToken"]);

    state = Auth(
      id: user["id"],
      userName: user["userName"],
      role: Role.values.byName(user["role"]),
      accessToken: user["accessToken"],
    );
  }

  Future<void> logout() async {
    // Clear refresh token
    await ref.read(secureStorageProvider).delete(StorageKeys.refreshToken);
    state = null;
  }
}

// Return an async provider of the AuthNotifier
final authProvider = NotifierProvider<AuthNotifier, Auth?>(AuthNotifier.new);
