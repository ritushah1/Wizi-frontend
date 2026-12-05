import 'dart:io' as io;
import 'dart:io';

import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:camera/camera.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import 'base/app_colors.dart';
import 'provider/home/home_screen_provider.dart';
import 'provider/home/tab_provider.dart';
import 'provider/permission/field_visibility_provider.dart';
import 'provider/permission/permission_provider.dart';
import 'screens/misc/app_routes.dart';
import 'screens/misc/splash_screen.dart';
import 'screens/misc/tf_lite.dart';
import 'responsive_ui/size_config.dart';
import 'services/notification_navigation_service.dart';
import 'services/notification_service.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('=== BACKGROUND MESSAGE HANDLER ===');
  debugPrint('Message ID: ${message.messageId}');
  debugPrint('Sent Time: ${message.sentTime}');
  debugPrint('Notification Title: ${message.notification?.title}');
  debugPrint('Notification Body: ${message.notification?.body}');
  debugPrint('Data Payload: ${message.data}');

  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase already initialized or failed in BG handler: $e');
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kDebugMode) {
    io.HttpClient.enableTimelineLogging = true;
  }

  // Parallelize critical initializations
  await Future.wait([

    dotenv.load(),
    _initializeFirebase(),
    SharedPreferences.getInstance().then((prefs) async {
      AppBadgePlus.updateBadge(0);
      _initializePrefs(prefs);
    }),
  ]);

  HttpOverrides.global = MyHttpOverrides();
  if (defaultTargetPlatform == TargetPlatform.android) {
    AndroidGoogleMapsFlutter.useAndroidViewSurface = true;
  }
  runApp(MyApp());
}

Future<void> _initializeFirebase() async {
  try {
    await Firebase.initializeApp().catchError((e) {
      debugPrint('FirebaseInit_Error: $e');
    });
  } catch (e) {
    debugPrint('FirebaseInit_Error: $e');
  }
}

void _initializePrefs(SharedPreferences mainPrefs) {
  var dir = mainPrefs.getString('direction');
  var timeIn = mainPrefs.getString('logTimeIn');
  var timeOut = mainPrefs.getString('logTimeOut');

  if (dir == null) {
    mainPrefs.setString('direction', 'in');
  }
  if (timeIn == null) {
    mainPrefs.setString('logTimeIn', '');
  }
  if (timeOut == null) {
    mainPrefs.setString('logTimeOut', '');
  }
}


class MyApp extends StatelessWidget {
  MyApp({super.key});
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey(debugLabel: "Main Navigator");

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          Provider<TFLiteService>(
            create: (_) => TFLiteService(),
            dispose: (_, service) => service.close(),
          ),
          ChangeNotifierProvider(create: (context) => HomeScreenProvider()),
          ChangeNotifierProvider(create: (context) => PermissionProvider()),
          ChangeNotifierProvider(create: (context) => ProfileFieldsProvider()),
          ChangeNotifierProvider(create: (context) => TabState()),
        ],
        child: GetMaterialApp(
          scaffoldMessengerKey: rootScaffoldMessengerKey,
          navigatorKey: navigatorKey,
          color: AppColors.primaryColor,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: false,
            pageTransitionsTheme: PageTransitionsTheme(
              builders: {
                TargetPlatform.android: ZoomPageTransitionsBuilder(),
              },
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.primaryColor,
            ),
            colorScheme: ColorScheme.fromSwatch().copyWith(primary: AppColors.primaryBtnColor),
            focusColor: AppColors.primaryColor,
            hoverColor: AppColors.primaryColor,
            fontFamily: 'NunitoSans',
            primaryColor: AppColors.primaryColor,
            iconTheme: const IconThemeData(color: Colors.grey),
            textTheme: const TextTheme(
              bodyLarge: TextStyle(
                color: Colors.black,
              ),
            ),
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: AppColors.primaryColor,
              selectionHandleColor: AppColors.primaryColor,
              selectionColor: AppColors.primaryColor,
            ),
          ),
          builder: (context, child) {
            // Initialize SizeConfig once at the top level
            SizeConfig().init(context);

            return SafeArea(
              bottom: true,
              top: false,
              left: false,
              right: false,
              child: child!,
            );
          },
          home: MyHomePage(
            navigatorKey: navigatorKey,
          ),
          routes: appRoutes,
        ));
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.navigatorKey});
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final NotificationService _notificationService;
  late final NotificationNavigationService _navigationService;

  @override
  void initState() {
    super.initState();
    _initializeServices();
  }

  /// Initialize notification and navigation services
  Future<void> _initializeServices() async {
    _notificationService = NotificationService();
    _navigationService = NotificationNavigationService(
      navigatorKey: widget.navigatorKey,
    );

    // Initialize notification service with callbacks
    await _notificationService.initialize(
      onNotificationTap: _handleNotificationTap,
      onOpenedApp: _handleMessageOpenedApp,
    );

    // Check if app was launched from a notification
    await _checkInitialMessage();
  }

  /// Handle notification tap from system tray (local notification)
  void _handleNotificationTap(NotificationResponse details) {
    debugPrint('=== NOTIFICATION TAP (Local) ===');
    debugPrint('Notification ID: ${details.id}');
    debugPrint('Action ID: ${details.actionId}');
    debugPrint('Input: ${details.input}');
    debugPrint('Raw Payload: ${details.payload}');

    final navigationData = _notificationService.parseNotificationPayload(details.payload);

    if (navigationData != null) {
      _navigationService.navigateFromNotification(navigationData);
    }
  }

  /// Handle notification tap when app is in background (Firebase message)
  void _handleMessageOpenedApp(RemoteMessage message) {
    debugPrint('=== MESSAGE OPENED APP (Background) ===');
    debugPrint('Message ID: ${message.messageId}');
    debugPrint('Sent Time: ${message.sentTime}');
    debugPrint('Notification Title: ${message.notification?.title}');
    debugPrint('Notification Body: ${message.notification?.body}');
    debugPrint('Data Payload: ${message.data}');

    final navigationData = {
      "screen": message.data['screen'] ?? '',
      "senderID": message.data['senderID'] ?? '',
    };
    _navigationService.navigateFromNotification(navigationData);
  }

  /// Check if app was launched from a notification
  Future<void> _checkInitialMessage() async {
    final initialMessage = await _notificationService.getInitialMessage();

    if (initialMessage != null) {
      final navigationData = {
        "screen": initialMessage.data['screen'] ?? '',
        "senderID": initialMessage.data['senderID'] ?? '',
      };
      _navigationService.navigateFromNotification(navigationData);
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryColor,
      ),
    );
    return const SplashScreen();
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

DateTime _lastChecked = DateTime.fromMillisecondsSinceEpoch(0);
bool _lastStatus = false;
const Duration _cacheDuration = Duration(seconds: 5);

Future<bool> checkConnectivity({bool force = false}) async {
  final now = DateTime.now();

  // Use cache only if:
  // - not forced
  // - last status was online
  // - cache is still valid
  if (!force && _lastStatus && now.difference(_lastChecked) < _cacheDuration) {
    return _lastStatus;
  }

  // Always check when forced OR when last status was offline
  _lastStatus = await InternetConnection().hasInternetAccess;
  debugPrint("[Internet Service] - $_lastStatus");
  if (_lastStatus) {
    _lastChecked = now;
  }

  return _lastStatus;
}

Future<bool> checkWifiOrMobileDataStatus() async {
  List<ConnectivityResult> isConnected = await Connectivity().checkConnectivity();
  for (var element in isConnected) {
    if (element == ConnectivityResult.wifi || element == ConnectivityResult.mobile) {
      return true;
    }
  }
  return false;
}