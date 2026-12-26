import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/auth/auth_notifier.dart';
import 'package:flutter_template/core/utils/show_toast.dart';
import 'package:flutter_template/l10n/locale_notifer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authProvider);

    final LocaleNotifier langNotifier = ref.read(localeProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.appTitle)),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(context.l10n.welcomeUser(auth!.userName)),
              FilledButton(
                onPressed: () {
                  if (context.l10n.localeName == 'ar') {
                    langNotifier.setLocale(const Locale('en'));
                  } else {
                    langNotifier.setLocale(const Locale('ar'));
                  }
                },
                child: Text(
                  context.l10n.localeName == 'ar' ? 'English' : 'العربية',
                ),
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
                child: Text(context.l10n.logout),
              ),

              FilledButton(
                style: const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.greenAccent),
                ),
                onPressed: () {
                  showToast(
                    title: "Success",
                    description: "This is a success toast",
                    type: ToastificationType.success,
                    duration: const Duration(seconds: 3),
                  );
                },
                child: Text(context.l10n.showToast),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
