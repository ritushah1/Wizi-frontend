// import 'dart:convert';
import 'package:flutter/material.dart';
// import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../base/session_expire_alert.dart';
// import '../screens/misc/access_denied_screen.dart';

/// Custom exception thrown when the network layer intercepts a 403 Forbidden
/// response. Screens should catch this gracefully or let it bubble up —
/// the [ApiResponseHandler] has already navigated to the Access Denied screen.
class PermissionDeniedException implements Exception {
  final String message;
  PermissionDeniedException([this.message = 'Permission denied']);

  @override
  String toString() => message;
}

/// Centralized API response handler that acts as an interceptor layer.
///
/// This class handles global HTTP status codes at the network layer so that
/// individual screens don't need to duplicate this logic:
///
///   • **403** → triggers [SessionExpireAlert] dialog (backward-compatible:
///     the network method still returns the timeout response model so existing
///     screen-level 403 checks keep working but are now redundant).
///
///   • **401** → (commented out) previously navigated to [AccessDeniedScreen]
///
/// ### Usage
/// Call [handleResponse] (or [handleStreamedResponse]) immediately after
/// receiving the HTTP response in every Network method, **before** the
/// `if (statusCode == 200)` block:
///
/// ```dart
/// final response = await http.get(...);
/// ApiResponseHandler.handleResponse(response, url: url);
/// // existing status-code logic follows...
/// ```
class ApiResponseHandler {
  ApiResponseHandler._(); // non-instantiable

  // /// Guard flag to prevent multiple 403 navigations from parallel API calls.
  // static bool _isHandling403 = false;

  // ──────────────────────────────────────────────────────────────────────────
  //  Public API
  // ──────────────────────────────────────────────────────────────────────────

  /// Inspects the HTTP [response] and handles global status codes.
  ///
  /// • **403** — shows [SessionExpireAlert] dialog; returns normally so the
  ///   caller can still return `fromJson(timeoutResponse)` for backward compat.
  ///
  /// • **401** — (commented out) previously navigated to [AccessDeniedScreen]
  ///
  /// For any other status code the method does nothing.
  static void handleResponse(http.Response response, {String? url}) {
    switch (response.statusCode) {
      case sessionTimeout: // 403
        _handle403SessionTimeout(url: url);
        break;

      // case 401:
      //   _handle401(response, url: url);
      //   break;
    }
  }

  /// Same as [handleResponse] but for streamed responses (MultipartRequest).
  static void handleStreamedResponse(
    http.StreamedResponse response, {
    String? url,
  }) {
    switch (response.statusCode) {
      case sessionTimeout: // 403
        _handle403SessionTimeout(url: url);
        break;

      // case 401:
      //   _handle401Streamed(url: url);
      //   break;
    }
  }

  /// Resets internal guard flags. Call after manual logout or in tests.
  static void reset() {
    SessionExpireAlert.reset();
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  Internal handlers
  // ──────────────────────────────────────────────────────────────────────────

  /// **403 Session Timeout** — shows [SessionExpireAlert].
  ///
  /// Does **not** throw so that the caller can still return the timeout model
  /// for backward compatibility. [SessionExpireAlert] already guards against
  /// duplicate dialogs via `_isDialogOpen`.
  static void _handle403SessionTimeout({String? url}) {
    debugPrint('[ApiResponseHandler] 🔒 403 Session Timeout. URL: $url');
    SessionExpireAlert().show();
  }

  // /// **401 Forbidden** — navigates to [AccessDeniedScreen] and throws.
  // static void _handle401(http.Response response, {String? url}) {
  //   debugPrint('[ApiResponseHandler] 🚫 401 Forbidden. URL: $url');
  //
  //   // Extract error message from response body (best-effort)
  //   String errorMessage = 'You do not have permission to access this resource.';
  //   try {
  //     final body = json.decode(response.body);
  //     if (body is Map &&
  //         body.containsKey('message') &&
  //         body['message'] != null &&
  //         body['message'].toString().trim().isNotEmpty) {
  //       errorMessage = body['message'].toString();
  //     }
  //   } catch (_) {
  //     // Body wasn't parseable — use default message
  //   }
  //
  //   _navigateToAccessDenied(errorMessage);
  //   throw PermissionDeniedException(errorMessage);
  // }
  //
  // /// **401 Forbidden (streamed)** — same but can't read body synchronously.
  // static void _handle401Streamed({String? url}) {
  //   debugPrint('[ApiResponseHandler] 🚫 401 Forbidden (streamed). URL: $url');
  //   const msg = 'You do not have permission to access this resource.';
  //   _navigateToAccessDenied(msg);
  //   throw PermissionDeniedException(msg);
  // }
  //
  // /// Pushes [AccessDeniedScreen] using GetX. Guarded to prevent
  // /// parallel API calls from stacking multiple Access Denied screens.
  // static void _navigateToAccessDenied(String message) {
  //   if (_isHandling403) return;
  //   _isHandling403 = true;
  //
  //   final context = Get.context;
  //   if (context == null) {
  //     debugPrint('[ApiResponseHandler] ⚠️ No context for 403 navigation');
  //     _isHandling403 = false;
  //     return;
  //   }
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     Get.to(() => AccessDeniedScreen(message: message));
  //
  //     // Allow a new 403 navigation after a cooldown
  //     Future.delayed(const Duration(seconds: 2), () {
  //       _isHandling403 = false;
  //     });
  //   });
  // }
}
