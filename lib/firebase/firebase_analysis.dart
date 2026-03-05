// import 'package:encrypter/packagemng.dart';

// class AppAnalytics {
//   static late FirebaseAnalytics _analytics;

//   static void init() {
//     _analytics = FirebaseAnalytics.instance;
//   }

//   static void trackPurchase(String productId, double price) {
//     _analytics.logPurchase(
//       currency: "USD",
//       transactionId: DateTime.now().millisecondsSinceEpoch.toString(),
//       value: price,
//       items: [
//         AnalyticsEventItem(
//           itemId: productId,
//           itemName: productId,
//           quantity: 1,
//           price: price,
//         ),
//       ],
//     );
//   }

//   static void trackAdView(String ad) =>
//       _analytics.logEvent(name: "ad_view_$ad");

//   static void trackFirstOpen() =>
//       _analytics.logEvent(name: "first_open_custom");

//   static void trackRecurrentOpen() =>
//       _analytics.logEvent(name: "recurrent_open");

//   static void trackNotificationOpen(String notificationId) {
//     _analytics.logEvent(
//       name: "notification_open",
//       parameters: {"notification_id": notificationId},
//     );
//   }

//   static void trackEvent(String event) {
//     _analytics.logEvent(name: event);
//   }
// }
