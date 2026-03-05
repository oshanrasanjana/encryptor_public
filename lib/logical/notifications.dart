import 'package:encrypter/packagemng.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationManager {
  static final _plugInstance = FlutterLocalNotificationsPlugin();
  static String normalChannel = 'Regular Notifications';
  static String normalChannelId = 'regular_notifications';

  static Future<void> initialize() async {
    const initAndroid = AndroidInitializationSettings('logo_round');
    const initSeting = InitializationSettings(android: initAndroid);
    await _plugInstance.initialize(
      settings: initSeting,
      onDidReceiveNotificationResponse: _onNotificationSelect,
      onDidReceiveBackgroundNotificationResponse: _onNotificationSelect,
    );
    _plugInstance.getNotificationAppLaunchDetails().then((launchDetails) {
      if (launchDetails != null && launchDetails.didNotificationLaunchApp) {
        _processNotification(
          launchDetails.notificationResponse?.id,
          launchDetails.notificationResponse?.payload,
        );
      }
    });
  }

  static Future<void> showNotification({
    required int id,
    required String title,
    String? body,
    required AndroidNotificationDetails androidDetails,
    String? payload,
  }) async {
    var notDetails = NotificationDetails(android: androidDetails);
    await _plugInstance.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: notDetails,
      payload: payload,
    );
  }

  static Future<void> scheduleNotification(
    int id, {
    required String title,
    String? body,
    required AndroidNotificationDetails androidDetails,
    required DateTime scheduledTime,
    String? payload,
  }) async {
    var notDetails = NotificationDetails(android: androidDetails);
    final time = tz.TZDateTime.from(scheduledTime, tz.local);
    await _plugInstance.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: time,
      notificationDetails: notDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: payload,
    );
  }

  static Future<void> cancelNotification({int? id}) async {
    if (id != null) {
      await _plugInstance.cancel(id: id);
      return;
    }
    await _plugInstance.cancelAll();
  }

  //
  //getters
  //

  static AndroidNotificationDetails getNotification(
    bool isLargeIcon, {
    int? progress,
    bool once = false,
  }) {
    var androidDetails = AndroidNotificationDetails(
      normalChannelId,
      normalChannel,
      importance: Importance.max,
      priority: Priority.high,
      autoCancel: false,
      showProgress: progress != null,
      progress: progress ?? 0,
      onlyAlertOnce: once,
      ongoing: once,
      silent: once,
      maxProgress: 100,
      //TODO largeIcon: isLargeIcon ? const DrawableResourceAndroidBitmap('celebrate') : null,
    );
    return androidDetails;
  }

  static Future<List<String?>> getSchedule() {
    return _plugInstance.pendingNotificationRequests().then(
      (v) => v.map((e) => e.body).toList(),
    );
  }

  //
  //callback for notificatons
  //
  static void _onNotificationSelect(NotificationResponse? response) {
    if (response != null) _processNotification(response.id, response.payload);
  }

  static void _processNotification(int? id, String? payload) async {
    NotificationManager.cancelNotification(id: id);
    final con = Get.find<MainController>();
    if (con.hasPassSplash.isFalse) {
      ever(con.hasPassSplash, (v) {
        if (v) _navigate(id, payload, con);
      });
      await Future.delayed(Duration(seconds: 5));
    } else {
      _navigate(id, payload, con);
    }
  }

  static void _navigate(int? id, String? payload, MainController con) async {
    // final prov = AdsProvider();
    // if (id == 0001 || id == 0005) {
    //   Get.to(() => PaymentPage());
    // }
    if (id == 0002) {
      final fileOps = FileOperations.fromJsonS(payload!);
      if (fileOps.end != ".enc") {
        // prov.showInterstitial(() {
        Get.to(() => Output(fileOps: fileOps));
        // });
      } else {
        // prov.showInterstitial(() {
        con.setSuccessOps(fileOps);
        Get.to(() => HomePage());
        // });
      }
    }
    if (id == 0003) {
      final fileOps = FileOperations.fromJsonS(payload!);
      con.setFileOps(fileOps);
      Get.to(() => HomePage());
    }
  }
}
