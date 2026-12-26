import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/constants/enums/network_status.dart';

final networkStatusProvider = StreamProvider<NetworkStatus>((ref) async* {
  final connectivity = Connectivity();

  // Check connection
  Future<NetworkStatus> checkInternet() async {
    final results = await connectivity.checkConnectivity();

    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      return NetworkStatus.notConnected;
    }

    try {
      final lookup = await InternetAddress.lookup('google.com');
      if (lookup.isNotEmpty && lookup.first.rawAddress.isNotEmpty) {
        return NetworkStatus.online;
      }
    } catch (_) {
      return NetworkStatus.offline;
    }
    return NetworkStatus.offline;
  }

  // Emit initial state
  yield await checkInternet();

  // Emit updates on connectivity changes
  await for (final _ in connectivity.onConnectivityChanged) {
    yield await checkInternet();
  }
});
