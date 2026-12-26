import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/auth/auth_notifier.dart';
import 'package:flutter_template/core/router/require_auth.dart';
import 'package:flutter_template/models/auth.dart';
import 'package:flutter_template/pages/home/home.dart';
import 'package:flutter_template/pages/login/login.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_routes.dart';

/// Notifies GoRouter to re-run `redirect` whenever `authProvider` changes.
class RouterRefreshNotifier extends ChangeNotifier {
  RouterRefreshNotifier(Ref ref) {
    ref.listen<Auth?>(authProvider, (_, _) => notifyListeners());
  }

  // So refresh is not attempted on every logout/login
  bool didAttemptRefresh = false;
}

final Provider<GoRouter> routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = RouterRefreshNotifier(ref);
  ref.onDispose(refreshNotifier.dispose);

  // Router
  return GoRouter(
    initialLocation: AppRoutes.index,

    refreshListenable: refreshNotifier,
    redirect: (context, state) async {
      return await requireAuth(ref, context, refreshNotifier, state);
    },
    routes: [
      GoRoute(path: AppRoutes.index, builder: (context, state) => const Home()),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const Login(),
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
});
