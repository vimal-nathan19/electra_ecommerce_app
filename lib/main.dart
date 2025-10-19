import 'package:electra/pages/authentication/firebase_options.dart';
import 'package:electra/pages/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// Future<void> firebaseMessagingBackgroundHandler
// (RemoteMessage message) async {
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform);
//   print("📩 Background Message ID: ${message.messageId}");
//   print("🔔 Title: ${message.notification?.title}");
//   print("📝 Body: ${message.notification?.body}");
// }
//
// final FlutterLocalNotificationsPlugin
// flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform);

  // FirebaseMessaging.onBackgroundMessage(
  //   firebaseMessagingBackgroundHandler);
  //
  // const AndroidNotificationChannel channel = AndroidNotificationChannel
  //   (
  //     'high_importance_channel',
  //     'High Importance Notifications',
  //     description: 'This channel is used for important notifications',
  //     importance: Importance.high
  // );
  //
  // await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
  //     AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(
  //     channel);
  //
  // const AndroidInitializationSettings
  // initializationSettingsAndroid = AndroidInitializationSettings(
  //   '@mipmap/ic_launcher');
  //
  // const InitializationSettings initializationSettings =
  // InitializationSettings(android: initializationSettingsAndroid);
  //
  // await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  // void initState() {
  //   super.initState();
  //   setupFCM();  }
  //
  // /// Handles user interaction with a notification when the app is in the background or terminated.
  // void _handleMessage(RemoteMessage? message) {
  //   if (message == null) return;
  //
  //   // Here, you can navigate to a specific screen based on the message data.
  //   // For example:
  //   // navigatorKey.currentState?.pushNamed('/notifications', arguments: message);
  //   print("🛑 App opened from a notification: ${message.notification?.title}");
  // }
  //
  // /// Initializes Firebase Cloud Messaging, requests permissions, and sets up listeners.
  // Future<void> setupFCM() async {
  //   FirebaseMessaging messaging = FirebaseMessaging.instance;
  //
  //   // 1. Request Notification Permissions
  //   NotificationSettings settings = await messaging.requestPermission(
  //     alert: true,
  //     badge: true,
  //     sound: true,
  //   );
  //
  //   if (settings.authorizationStatus == AuthorizationStatus.authorized) {
  //     print('✅ Notification Permission Granted');
  //   } else {
  //     print('❌ Notification Permission Denied');
  //   }
  //
  //   // 2. Get the FCM Token
  //   String? token = await messaging.getToken();
  //   print("📱 FCM Token: $token");
  //
  //   // 3. Handle terminated state:
  //   // If the app is opened from a terminated state via a notification,
  //   // get the initial message.
  //   RemoteMessage? initialMessage = await messaging.getInitialMessage();
  //   if (initialMessage != null) {
  //     _handleMessage(initialMessage);
  //   }
  //
  //   // 4. Handle background state:
  //   // This listener is triggered when the app is in the background and the user
  //   // taps on the notification.
  //   FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  //
  //   // 5. Handle foreground state:
  //   // This listener is triggered when a notification is received while the app is
  //   // in the foreground.
  //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //     print("📬 Foreground Notification: ${message.notification?.title}");
  //     RemoteNotification? notification = message.notification;
  //     AndroidNotification? android = message.notification?.android;
  //
  //     // Display a local notification to the user.
  //     if (notification != null && android != null) {
  //       flutterLocalNotificationsPlugin.show(
  //         notification.hashCode,
  //         notification.title,
  //         notification.body,
  //         NotificationDetails(
  //           android: AndroidNotificationDetails(
  //             'high_importance_channel', // Use your channel ID
  //             'High Importance Notifications', // Use your channel name
  //             icon: '@mipmap/ic_launcher',
  //           ),
  //         ),
  //       );
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// class _MyAppState extends State<MyApp> {
//   @override
//   void initState() {
//     super.initState();
//     setupFCM();
//   }
//
//   Future<void> setupFCM() async {
//     FirebaseMessaging messaging = FirebaseMessaging.instance;
//
//     NotificationSettings settings = await
//     messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true
//     );
//
//     print(settings.authorizationStatus == AuthorizationStatus.authorized
//     ? '✅ Notification Permission Granted' : '❌ Notification Permission Denied');
//
//     String? token = await messaging.getToken();
//     print("📱 FCM Token: $token");
//
//
//     FirebaseMessaging.onMessage.listen(
//       (RemoteMessage message){
//         print("📬 Foreground Notification: ${message.notification?.title}");
//
//         RemoteNotification? notification = message.notification;
//         AndroidNotification? android = message.notification?.android;
//
//         if(notification != null && android != null){
//           flutterLocalNotificationsPlugin.show(
//               notification.hashCode,
//               notification.title,
//               notification.body,
//               NotificationDetails(
//                   android: AndroidNotificationDetails(
//                       'high_importance_channel',
//                       'High Importance Notifications',
//                       icon: '@mipmap/ic_launcher'
//                   )
//               )
//           );
//         }
//       });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((
//         RemoteMessage message){
//       print("🚀 Notification Clicked while App Opened");
//       print("🔔 Title: ${message.notification?.title}");
//     });
//
//     Notification RemoteMessage? initialMessage = await
//     FirebaseMessaging.instance.getInitialMessage();
//
//     if(initialMessage != null){
//     print("🛑 App Opened from Terminated Notification");
//     print("🔔 Title: ${initialMessage.notification?.title}");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp( // Added const
//       debugShowCheckedModeBanner: false,
//       home: SplashScreen(),
//     );
//   }