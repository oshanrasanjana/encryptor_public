import 'package:encrypter/packagemng.dart';

class SharedPref {
  // static Future<void> saveBool(bool bool, String name) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setBool(name, bool);
  // }

  // static Future<bool?> getBool(String name) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getBool(name);
  // }
  static Future<void> saveLoad() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("load", true);
  }

  static Future<bool> getLoad() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("load") ?? false;
  }

  // static Future<void> saveShowedFree() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setBool("showed_free", true);
  // }

  // static Future<bool> getShowedFree() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getBool("showed_free") ?? false;
  // }

  // static Future<void> saveExpire() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setBool("is_free_expired", true);
  // }

  // static Future<bool> getExpire() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getBool("is_free_expired") ?? false;
  // }

  // static Future<void> saveUsage(LimitHandler us, [bool isReset = false]) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setString("app_usage", us.toJsonString());

  //   final existingResetTime = prefs.getString("app_usage_reset_time");
  //   if (isReset || existingResetTime != null) {
  //     prefs.setString(
  //       "app_usage_reset_time",
  //       DateTime.now().add(Duration(days: 365)).toIso8601String(),
  //     );
  //   }
  // }

  // static Future<LimitHandler> getUsage() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   final res = prefs.getString("app_usage");
  //   return res == null ? LimitHandler() : LimitHandler.withString(res);
  // }

  // static Future<DateTime> getUsageReset() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   final res = prefs.getString("app_usage_reset_time");
  //   return res == null
  //       ? DateTime.now().add(Duration(days: 365))
  //       : DateTime.parse(res);
  // }
}
