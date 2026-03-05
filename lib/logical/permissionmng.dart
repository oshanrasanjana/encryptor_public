import 'package:encrypter/packagemng.dart';

class Permissionhandler {
  static Future<bool> notification() async {
    final stat = await Permission.notification.request();
    return stat == PermissionStatus.granted;
  }
  static Future<bool> battery() async {
    final stat = await Permission.ignoreBatteryOptimizations.request();
    return stat == PermissionStatus.granted;
  }
}
