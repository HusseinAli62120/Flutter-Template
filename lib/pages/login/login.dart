import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/auth/auth_notifier.dart';
import 'package:flutter_template/l10n/locale_notifer.dart';
import 'package:material_ui/material_ui.dart';

class Login extends ConsumerWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              FilledButton(
                onPressed: () {
                  final AuthNotifier authNotifier = ref.read(
                    authProvider.notifier,
                  );

                  authNotifier.setAuth(
                    user: {
                      "id": "1",
                      "userName": "User-1",
                      "role": "superAdmin",
                    },
                    accessToken: "accessToken",
                    refreshToken: "refreshToken",
                  );
                },
                child: Text(context.l10n.login),
              ),

              FilledButton(
                onPressed: () {
                  final AuthNotifier authNotifier = ref.read(
                    authProvider.notifier,
                  );

                  authNotifier.setAuth(
                    user: {"id": "1", "userName": "Hono", "role": "superAdmin"},
                    accessToken: "accessToken",
                    refreshToken: "refreshToken",
                  );
                },
                child: Text(context.l10n.signup),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
