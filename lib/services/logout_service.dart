import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/login_screen.dart';
import '../network/network.dart';
import '../network/api_response_handler.dart';

class LogoutService {

  static Future<void> performLogout(BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      Network.currentPermission = '';
      if (context.mounted) {
        ApiResponseHandler.reset();
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const LogInScreen(),
          ),
          (Route<dynamic> route) => false,
        );
      }
    } catch (e) {
      debugPrint("Error during logout: $e");
      // Even if there's an error, try to navigate to login
      if (context.mounted) {
        ApiResponseHandler.reset();
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const LogInScreen(),
          ),
          (Route<dynamic> route) => false,
        );
      }
    }
  }
}
