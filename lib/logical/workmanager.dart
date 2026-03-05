// import 'package:encrypter/packagemng.dart';

// @pragma('vm:entry-point')
// void dataSyncCallback() {
//   Workmanager().executeTask((task, inputData) async {
//     // if (task == "regularSync") {
//     //   await Firebase.initializeApp(
//     //     options: DefaultFirebaseOptions.currentPlatform,
//     //   );
//     //   return await DataSyncManger.syncData();
//     // }
//     // if (task == "endFreeVersion") {
//     //   await SharedPref.saveExpire();
//     //   await NotificationManager.initialize();
//     //   NotificationManager.showNotification(
//     //     id: 0001,
//     //     title: "Your Free 24 Hours Trial has ended 😞",
//     //     body:
//     //         "Ads will Start to Serve & Premium Features will Disabled. Click Here To Continue Premium 😎 Access",
//     //     androidDetails: NotificationManager.getNotification(false),
//     //   );
//     //   return true;
//     // }
//     if (task == "updateUsage") {
//       await SharedPref.saveUsage(LimitHandler(),true);
//       NotificationManager.showNotification(
//         id: 0005,
//         title: "Limit Update",
//         body: "Your Yearly Free Quota Updated",
//         androidDetails: NotificationManager.getNotification(false),
//       );
//       return true;
//     }
//     return Future.value(false);
//   });
// }

// void scheduleATask(
//   String name, {
//   DateTime? whenS,
//   bool needNetwork = false,
//   bool heavy = false,
//   ///Used only if repeats
//   Duration? frequency,
// }) {
//   final now = DateTime.now();
//   final date = DateTime(now.year, now.month, now.day + 1);
//   final worker = Workmanager();
//   final mname = 'High Intensive background Task';
//   final inDe = kDebugMode
//       ? Duration(seconds: 10)
//       : (whenS ?? date).difference(now);
//   final cont = Constraints(
//     networkType: needNetwork ? NetworkType.connected : NetworkType.notRequired,
//     requiresDeviceIdle: heavy,
//   );
//   final backD = const Duration(hours: 8);
//   if (frequency == null) {
//     worker.registerOneOffTask(
//       mname,
//       name,
//       initialDelay: inDe,
//       constraints: cont,
//       backoffPolicyDelay: backD,
//       existingWorkPolicy: ExistingWorkPolicy.keep,
//     );
//     return;
//   }
//   worker.registerPeriodicTask(
//     mname,
//     name,
//     initialDelay: inDe,
//     constraints: cont,
//     backoffPolicyDelay: backD,
//     existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
//     frequency: frequency,
//   );
// }

// void cancellAllWorks() {
//   Workmanager().cancelAll();
// }
