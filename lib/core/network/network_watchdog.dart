// lib/core/network/network_watchdog.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/constants/enums/network_status.dart';
import 'package:material_ui/material_ui.dart';

import 'connectivity_provider.dart';

// This widget watches the network status and displays a message/screen if there is no internet connection or when connection is cut off.
class NetworkWatchdog extends ConsumerWidget {
  const NetworkWatchdog({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(networkStatusProvider).value;
    final isDisconnected =
        status == NetworkStatus.notConnected || status == NetworkStatus.offline;

    return Stack(
      children: [
        child,
        if (isDisconnected)
          Positioned.fill(
            child: Material(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Center(
                child: Text(
                  status == NetworkStatus.notConnected
                      ? 'No network connection'
                      : 'Connected, but no internet access',
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// TODO: Implement a proper ui for this page with double back to exit
