import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/logout_service.dart';

const int sessionTimeout = 403;

class SessionExpireAlert {
  static bool _isDialogOpen = false;
  static bool _isHandlingTimeout = false;

  void show([BuildContext? context]) {
    // If already handling timeout, don't show another dialog
    if (_isHandlingTimeout) return;
    if (_isDialogOpen) return;

    final ctx = context ?? Get.context;
    if (ctx == null) return;

    _isDialogOpen = true;
    _isHandlingTimeout = true;

    showDialog(
      context: ctx,
      barrierDismissible: false,
      builder: (dialogContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: AlertDialog(
            title: const Text('Session Timeout'),
            content: const Text('Your session has timed out. Please log in again.'),
            actions: [
              ElevatedButton(
                onPressed: () async {
                  // Flags are cleared by LogoutService via ApiResponseHandler.reset()
                  // just before navigation, minimising the race-condition window.
                  // Use outer screen context (ctx) for proper provider access.
                  await LogoutService.performLogout(ctx);
                },
                child: const Text('Login'),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Reset the timeout handling state. Call this after successful logout/login.
  static void reset() {
    _isDialogOpen = false;
    _isHandlingTimeout = false;
  }
}
