import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationServices{
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  // Request notification Permission

  requestNotificationPermission() async{
    NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        carPlay: true,
        criticalAlert: true,
        providesAppNotificationSettings: true,
        sound: true
    );

    if(settings.authorizationStatus == AuthorizationStatus.authorized){
      debugPrint('Granted');
    }else if(settings.authorizationStatus == AuthorizationStatus.provisional){
      debugPrint('Provisioning Granted');
    }
    else{
      debugPrint('Denied permission');
    }

  }

  // Initialize notifications
  Future<void> initLocalNotifications(BuildContext context, RemoteMessage message) async{
    // For android initialization
    var androidInitializationSettings = const AndroidInitializationSettings('ic_notification');
    var iosInitializationSettings = const DarwinInitializationSettings();
    // Initialize local notification
    var initializationSetting = InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings
    );
    await _flutterLocalNotificationsPlugin.initialize(initializationSetting, onDidReceiveNotificationResponse: (payload){});
  }

  // Firebase init
  void firebaseInit(){
    FirebaseMessaging.onMessage.listen((message){
      showNotification(message);
    });
  }
  // Showing the notification
  showNotification(RemoteMessage message){
    AndroidNotificationChannel channel = AndroidNotificationChannel(
        Random.secure().nextInt(10000).toString(),  // Creating a random notification channel for getting notification
        'High Importance Notification',
        importance: Importance.high
    );
    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
    channel.id.toString(), channel.name.toString(),
    channelDescription: 'Any channel description',
      importance: Importance.high,
      priority: Priority.high,
      ticker: 'ticker',
      icon: 'ic_notification',
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails
    );

    Future.delayed(Duration.zero, (){
      _flutterLocalNotificationsPlugin.show(0, message.notification!.title ?? '', message.notification!.body ?? '', notificationDetails);
    });
  }


  // Get token
  Future<String> getDeviceToken() async{
    String? token= await messaging.getToken();
    return token!;
  }


}