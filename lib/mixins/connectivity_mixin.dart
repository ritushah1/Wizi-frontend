import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:hrms/main.dart';

mixin ConnectivityMixin<T extends StatefulWidget> on State<T> {
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  bool wasOffline = false;

  bool _initialized = false;
  bool _checking = false;

  Timer? _retryTimer;
  int _retryCount = 0;

  static const int _maxRetries = 5;
  static const Duration _retryDelay = Duration(seconds: 2);

  void _log(String msg) {
    debugPrint('[ConnectivityMixin] $msg');
  }

  @override
  void initState() {
    super.initState();
    _log('initState()');

    _resolveInitialState();

    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((_) {
      _log('Connectivity changed → trigger recheck');
      _handleConnectivityChange();
    });
  }

  /// ---------- INITIAL CHECK ----------
  Future<void> _resolveInitialState() async {
    _log('_resolveInitialState()');

    final hasInternet = await checkInternetConnectivity();
    wasOffline = !hasInternet;

    _log('Startup resolved → hasInternet=$hasInternet');
    _initialized = true;
  }

  /// ---------- STREAM TRIGGER ----------
  Future<void> _handleConnectivityChange() async {
    if (!_initialized || _checking) return;

    _checking = true;

    try {
      await Future.delayed(const Duration(seconds: 1));

      // ✅ FIX 1: force: true bypasses cache on every network change event
      final hasInternet = await checkInternetConnectivity(force: true);
      _log('Recheck → hasInternet=$hasInternet | wasOffline=$wasOffline');

      if (!hasInternet && !wasOffline) {
        // ONLINE → OFFLINE
        _log('Internet LOST');
        wasOffline = true;
        _retryCount = 0;
        _cancelRetry();

        if (mounted) {
          await onConnectionLost();
        }

        _scheduleRetry();
      } else if (hasInternet && wasOffline) {
        // OFFLINE → ONLINE
        _log('Internet RESTORED');
        wasOffline = false;
        _retryCount = 0;
        _cancelRetry();

        if (mounted) {
          await onConnectionRestored();
        }
      }
    } finally {
      _checking = false;
    }
  }

  /// ---------- RETRY ----------
  void _scheduleRetry() {
    if (_retryCount >= _maxRetries || !wasOffline) return;

    _retryCount++;
    _log('Retry $_retryCount / $_maxRetries');

    _retryTimer?.cancel();
    _retryTimer = Timer(_retryDelay, () async {
      if (!mounted || !wasOffline) return;

      // Check if any connectivity source is available
      final connectivityResults = await Connectivity().checkConnectivity();
      final hasAnyConnectivity =
          connectivityResults.isNotEmpty && !connectivityResults.every((r) => r == ConnectivityResult.none);

      _log('Retry check → hasAnyConnectivity=$hasAnyConnectivity');

      // If no connectivity source at all (WiFi/mobile data off), stop retrying
      if (!hasAnyConnectivity) {
        _log('No connectivity source available, stopping retries');
        _retryCount = 0;
        return;
      }

      // ✅ FIX 2: force: true ensures retries never return a stale cached result
      final hasInternet = await checkInternetConnectivity(force: true);
      _log('Internet check → $hasInternet');

      if (hasInternet) {
        wasOffline = false;
        _retryCount = 0;

        if (mounted) {
          await onConnectionRestored();
        }
      } else {
        _scheduleRetry();
      }
    });
  }

  void _cancelRetry() {
    _retryTimer?.cancel();
    _retryTimer = null;
  }

  @override
  void dispose() {
    _log('dispose()');
    _cancelRetry();
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  // ✅ FIX 3: accepts and forwards the force parameter
  Future<bool> checkInternetConnectivity({bool force = false}) async {
    final result = await checkConnectivity(force: force);
    _log('checkInternetConnectivity() → $result');
    return result;
  }

  /// Called ONLY after real offline → online
  Future<void> onConnectionRestored();

  /// Called ONLY after real online → offline
  Future<void> onConnectionLost() async {
    _log('onConnectionLost()');
  }
}
