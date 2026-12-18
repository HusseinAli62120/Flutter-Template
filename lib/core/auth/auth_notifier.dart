import 'dart:async';

import 'package:flutter_learn/models/auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthNotifier extends Notifier<Auth?> {
  @override
  Auth? build() {
    // RequireAuth will set this to the user value if present , otherwise it will be null
    return null;
  }

  Future<void> login() async {
    // Set the refresh token to secure storage and set the auth state
  }

  Future<void> logout() async {
    // Clear the refresh token and set the auth state to null
  }
}

// Return an async provider of the AuthNotifier
final authProvider = NotifierProvider<AuthNotifier, Auth?>(AuthNotifier.new);
