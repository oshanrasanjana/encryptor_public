// import 'package:encrypter/packagemng.dart';
// ///required [isAdsAllowed] to show watch ad button
// Future<bool> showLimitDialog(
//   String title,
//   String text,
//   String cancelText,
//   String emojy, [
//   bool isAdsAllowed = false,
// ]) async {
//   final result = await UserInt.showAppDialog<bool?>(
//     title,
//     showButtons: false,
//     child: Column(
//       spacing: 12,
//       children: [
//         Text(emojy, style: TextStyle(fontSize: 60)),
//         Text(
//           text,
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.w400,
//             color: Color.fromARGB(255, 203, 206, 210),
//           ),
//         ),
//         if (isAdsAllowed)
//         Obx(
//           () => Opacity(
//             opacity: Get.find<NetworkController>().netStat.isFalse ? 0.6 : 1,
//             child: LowRoundedButton(
//               label: "Watch Ad",
//               maxsize: Size(Get.width * 09, 50),
//               foreground: Colors.black,
//               background: Color.fromARGB(221, 253, 189, 99),
//               icon: Icons.video_camera_back_outlined,
//               isRight: false,
//               onPressed: Get.find<NetworkController>().netStat.isFalse
//                   ? () {
//                       showSnack(
//                         title: "No Internet!",
//                         description:
//                             "Check Your Internet Connection and Try Again",
//                         type: SnackType.warning,
//                       );
//                     }
//                   : () => AdsProvider().showRewarded(
//                       (it) => Get.backM(result: it != null),
//                     ),
//             ),
//           ),
//         ),
//         LowRoundedButton(
//           label: "Purchase Premium",
//           maxsize: Size(Get.width * 09, 50),
//           foreground: Colors.white,
//           icon: Icons.attach_money_outlined,
//           isRight: false,
//           background: Get.theme.colorScheme.primary,
//           onPressed: () async {
//             await Get.to(() => PaymentPage());
//             Get.backM(result: Get.find<ProfileController>().isPremium);
//           },
//         ),
//       ],
//     ),
//   );
//   if (result == null) {
//     showSnack(
//       title: "Cancellation! ",
//       description: cancelText,
//       type: SnackType.info,
//     );
//     return false;
//   }
//   if (!result) {
//     showSnack(
//       title: "Oh no!",
//       description:  "${isAdsAllowed? "Purchase / Reward Ad":"Purchase"} Didn't Succeded",
//       type: SnackType.warning,
//     );
//   }
//   return result;
// }
