import 'package:flutter_learn/core/auth/auth_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(auth!.userName),
              FilledButton(
                onPressed: () {
                  debugPrint('This is a cool template');
                },
                child: const Text("Click Me!!!"),
              ),

              FilledButton(
                style: const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.red),
                ),
                onPressed: () async {
                  final AuthNotifier authNotifier = ref.read(
                    authProvider.notifier,
                  );

                  await authNotifier.logout();
                },
                child: const Text("Logout"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
