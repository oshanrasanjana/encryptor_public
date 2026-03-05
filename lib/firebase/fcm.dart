// import 'package:encrypter/packagemng.dart';

// class FirebaseFCM {
//   static final _messenger = FirebaseMessaging.instance;

//   static Future<void> initialize() async {
//     final settings = await _messenger.requestPermission();
//     final res = await Permission.ignoreBatteryOptimizations.request();

//     if (settings.authorizationStatus != AuthorizationStatus.authorized ||
//         !res.isGranted) {
//       showSnack(
//         title: "Not Allowed!",
//         description:
//             "You may miss out on important notifications. Go to settings to allow notifications and ignore battery optimization.",
//         type: SnackType.warning,
//       );
//     }
//     //FirebaseMessaging.onMessage.listen(_handleMessage);
//     FirebaseMessaging.onMessageOpenedApp.listen(_handleAppLaunch);
//   }

//   static void handelAppLaunches() async {
//     final initialMessage = await _messenger.getInitialMessage();
//     if (initialMessage != null) {
//       await Future.delayed(const Duration(seconds: 5));
//       AppAnalytics.trackNotificationOpen(
//         initialMessage.messageId ?? "default_promo",
//       );
//       _handleMessage(initialMessage);
//     }
//   }

//   static void _handleAppLaunch(RemoteMessage event) {
//     AppAnalytics.trackNotificationOpen(event.messageId ?? "default_promo");
//     _handleMessage(event);
//   }

//   static void _handleMessage(RemoteMessage message) async {
//     debugPrint("Message Received ${message.toMap()}");
//     if (message.data.isEmpty) return;
//     final data = message.data;
//     if (data["name"] == "base_memories_notification") return;
//     //TODO:handel navigations if needed
//   }
// }
