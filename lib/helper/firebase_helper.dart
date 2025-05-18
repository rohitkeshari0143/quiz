import 'dart:io';

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

class FirebaseHelper {
  FirebaseHelper._();
  static final FirebaseHelper _instance = FirebaseHelper._();
  static FirebaseHelper get instance => _instance;

  final _fcm = FirebaseMessaging.instance;
  final _remoteConfig = FirebaseRemoteConfig.instance;

  /// Initialize firebase crashlytics
  void initCrashlytics() {
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };

    /// Pass all uncaught asynchronous errors that
    /// aren't handled by the Flutter framework to Crashlytics
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  /// Initialize firebase app check
  Future<void> initAppCheck() async {
    if (!kDebugMode) {
      await FirebaseAppCheck.instance.activate(
        webProvider: ReCaptchaV3Provider('site-key'),
        androidProvider: AndroidProvider.playIntegrity,
        appleProvider: AppleProvider.appAttest,
      );
    } else {
      await FirebaseAppCheck.instance.activate(
        webProvider: ReCaptchaV3Provider('site-key'),
        androidProvider: AndroidProvider.debug,
        appleProvider: AppleProvider.debug,
      );
    }
  }

  /// Initialize firebase remote config
  Future<void> initRemoteConfig() async {
    await _remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(hours: 3),
      ),
    );
    await _remoteConfig.fetchAndActivate();
  }

  /*
  /// Handle incoming notifications in the app
  Future<void> initFcm() async {
    /// Returns a [Future] containing a RemoteMessage
    /// if the app is opened from a terminated state
    final message = await _fcm.getInitialMessage();
    if (message != null) await handleNotification(message);

    /// Returns a [Stream] that is called when a user
    /// presses a notification message displayed via FCM.
    /// Note: A Stream event will be sent if the app has
    /// opened from a background state (not terminated).
    FirebaseMessaging.onMessageOpenedApp.listen(handleNotification);

    /// Returns a [Stream] of RemoteMessage when the app is in foreground state
    FirebaseMessaging.onMessage.listen(handleNotification);
  }

   */

  /// Request permission for push notifications
  Future<void> requestNotificationPermission() async {
    await _fcm.requestPermission();

    /// Only required for iOS
    if (Platform.isIOS) {
      await _fcm.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  /// Get FCM Token
  Future<String?> getFcmToken() async {
    return await _fcm.getToken();
  }
}
