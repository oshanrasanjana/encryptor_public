import 'package:encrypter/packagemng.dart';

Future<T> showOverlay<T>(
  Future<T> Function() function, {
  String? text,
  Widget? child,
}) async {
  assert(text != null || child != null, "Can't both Text and Child Be Empty ");
  return await Get.showOverlay(
    asyncFunction: function,
    loadingWidget: child ?? fullScreenText(text!),
    opacity: 0.85,
  );
}

Widget fullScreenText(String t,
    [Color? backGround, Color? textColor, bool showProgress = true]) {
  return Container(
    color: backGround,
    height: Get.height,
    width: Get.width,
    child: Center(
      child: Column(
        spacing: showProgress ? 12 : 0,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            t,
            style: Get.theme.textTheme.bodyMedium?.copyWith(
              fontSize: 22,
              color: textColor ?? Get.theme.colorScheme.secondary,
            ),
          ),
          if (showProgress) const CircularProgressIndicator(),
        ],
      ),
    ),
  );
}
