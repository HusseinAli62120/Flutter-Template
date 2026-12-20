import 'package:flutter_learn/core/auth/auth_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class Login extends ConsumerWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: FilledButton(
          onPressed: () {
            final AuthNotifier authNotifier = ref.read(authProvider.notifier);

            authNotifier.login(
              user: {
                "id": "1",
                "userName": "User-1",
                "role": "superAdmin",
                "accessToken": "accessToken",
              },
            );
          },
          child: const Text("Login"),
        ),
      ),
    );
  }
}
