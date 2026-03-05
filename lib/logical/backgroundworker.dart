import 'dart:ui';
import 'package:encrypter/packagemng.dart';

Future<bool> startBackgroundTask(String name, ServiceData da) async {
  final perm = await Permissionhandler.battery();
  final perm2 = await Permissionhandler.notification();
  if (!perm || !perm2) {
    final stat = await showPermissionwarning();
    if (!stat) return false;
  }
  final service = FlutterBackgroundService();
  if ((await service.isRunning())) {
    showSnack(
      title: "Cancellation!",
      description:
          "A task is already running on background. Please Try after It Completed",
      type: SnackType.warning,
    );
    return false;
  }
  await service.startService();
  service.invoke(name, da.toJson());
  return true;
}

Future<bool> showPermissionwarning() async {
  final result = await UserInt.showAppDialog<bool?>(
    "Permission Needed",
    showButtons: false,
    child: Column(
      spacing: 12,
      children: [
        Text("😩", style: TextStyle(fontSize: 60)),
        Text(
          "We need Both Notfication and Battery Opt Permission to Run Background Tasks. If You Dont See The Pop Up Plese Allow On Settings and Click 'Verify'",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: Color.fromARGB(255, 203, 206, 210),
          ),
        ),
        LowRoundedButton(
          label: "Grant Permission | Verify",
          maxsize: Size(Get.width * 09, 50),
          foreground: Colors.white,
          background: Get.theme.colorScheme.primary,
          onPressed: () async {
            final perm = await Permissionhandler.battery();
            final perm2 = await Permissionhandler.notification();
            Get.backM(result: perm && perm2);
          },
        ),
        LowRoundedButton(
          label: "Cancel Background",
          maxsize: Size(Get.width * 09, 50),
          foreground: Colors.black,
          background: const Color.fromARGB(255, 238, 235, 235),
          onPressed: () => Get.backM(),
        ),
      ],
    ),
  );
  if (result == null || !result) {
    showSnack(
      title: "Cancellation! ",
      description:
          "The Opertaion Won't Be backgrounded : Keep The App Open Untill Operation Finishes",
      type: SnackType.info,
    );
    return false;
  }
  return result;
}

Future<void> initializeService() async {
  final service = FlutterBackgroundService();
  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      isForegroundMode: true,
      autoStart: false,
      autoStartOnBoot: false,
      notificationChannelId: 'regular_notifications',
      initialNotificationTitle: 'Background Operation',
      foregroundServiceNotificationId: 0004,
      foregroundServiceTypes: [AndroidForegroundType.dataSync],
      initialNotificationContent:
          'Background operation has Started Successfuly',
    ),
    iosConfiguration: IosConfiguration(
      autoStart: false,
      onForeground: onStart,
      onBackground: onIosBackground,
    ),
  );
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) {
  service.on('startBgtask').listen((event) async {
    WidgetsFlutterBinding.ensureInitialized();
    DartPluginRegistrant.ensureInitialized();
    final da = ServiceData.fromJson(event ?? {});
    final file = da.fileOps;
    await file.loadData();
    FileOperations? response;
    String? error;
    final isEn = da.t == BackgroundSerType.encryption;
    FileOperations().showNotification(isEn, 0);
    if (isEn) {
      (response, error) = await file.encryptData(
        RootIsolateToken.instance,
        true,
      );
    } else {
      (response, error) = await file.decryptData(
        file.encryptionKey!,
        RootIsolateToken.instance,
        isOld: da.isOld,
        isBack: true,
      );
    }
    NotificationManager.cancelNotification(id: 0004);
    if (response == null) {
      NotificationManager.showNotification(
        id: 0003,
        title: "Your background Operation Failed",
        body: error ?? "Something Unexpected Happened",
        androidDetails: NotificationManager.getNotification(false),
        payload: file.toString(),
      );
      service.stopSelf();
      return;
    }
    response.encryptionKey = null;
    NotificationManager.showNotification(
      id: 0002,
      title: "Background Operation Completed ✔",
      body:
          "Your File has been Successfully ${da.t.name} Click Here To See, Save or Share Result",
      androidDetails: NotificationManager.getNotification(false),
      payload: response.toString(),
    );
    service.stopSelf();
  });
}

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async => true;
