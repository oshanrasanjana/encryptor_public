// import 'package:crypto/crypto.dart';
// import 'package:encrypter/packagemng.dart';

// class Purchase {
//   final _con = Get.find<PurchaseController>();
//   Purchase() {
//     InAppPurchase.instance.purchaseStream.listen(
//       (productItems) => _con.bouncer.call(() async {
//         final item = productItems.firstOrNull;
//         //no purchase result
//         if (item == null) {
//           showSnack(
//             title: "Oh No",
//             description: "Unknown  Error Occured! : Contact Support",
//             type: SnackType.failure,
//           );

//           return;
//         }
//         final con = Get.find<ProfileController>();
//         switch (item.status) {
//           case PurchaseStatus.pending:
//             showSnack(
//               title: "Pending payment",
//               description:
//                   "Payment is Pending We'll Let You Know When It's Done",
//               type: SnackType.info,
//             );
//             FirestoreDb.setReceipt(
//               json.encode({
//                 "receipt": item.verificationData.toJsonString(),
//                 "status": "pending",
//               }),
//             );
//             return;
//           case PurchaseStatus.purchased:
//             final ack = await completePay(item);
//             if (!ack) {
//               showSnack(
//                 title: "Oh No",
//                 description:
//                     "paymenmt Acknowledge Failed , Your Money Will Be Refunded In Few Minutes",
//                 type: SnackType.failure,
//               );
//               return;
//             }
//             FirestoreDb.setReceipt(item.verificationData.toJsonString());
//             showSnack(
//               title: "Oooh Yaaah",
//               description: "Activation Succeded",
//               type: SnackType.success,
//             );
//             con.activatePremium(
//               isSubscribed: Packages.monthly.data.id == item.productID,
//             );

//             Get.offAll(() => const SplashScreen());
//             // _con.loadPacks();
//             AppAnalytics.trackPurchase(
//               item.productID,
//               double.tryParse(
//                     Packages.values
//                         .firstWhere((p) => p.data.id == item.productID)
//                         .data
//                         .price,
//                   ) ??
//                   0,
//             );
//             cancellAllWorks();
//             return;
//           case PurchaseStatus.error:
//             showSnack(
//               title: "Payment Failed",
//               description: "Payment Failed With Error : ${item.error!.code}",
//               type: SnackType.failure,
//             );
//             return;
//           case PurchaseStatus.restored:
//             throw UnimplementedError();
//           case PurchaseStatus.canceled:
//             showSnack(
//               title: "Mmmm",
//               description: "Operaion Cancellled",
//               type: SnackType.warning,
//             );
//             if (con.isPremium) {
//               con.activatePremium(val: false );
//               FirestoreDb.setReceipt(null);
//               Get.offAll(() => const SplashScreen());
//             }
//             scheduleATask(
//               "updateUsage",
//               whenS: DateTime.now(),
//               frequency: Duration(days: 365),
//             );
//             return;
//         }
//       }),
//     );
//     debugPrint("Purchase Listner Registered");
//   }
//   Future<String?> _getUIdHash() async {
//     String? uId = await Authentications().getId();
//     if (uId == null) return null;
//     final bytes = utf8.encode(uId);
//     return md5.convert(bytes).toString();
//   }

//   Future<bool> startPurchase(
//     ProductDetails deta,
//     GooglePlayPurchaseDetails? value,
//   ) async {
//     try {
//       return InAppPurchase.instance.buyNonConsumable(
//         purchaseParam: value != null
//             ? GooglePlayPurchaseParam(
//                 productDetails: deta,
//                 applicationUserName: await _getUIdHash(),
//                 changeSubscriptionParam: ChangeSubscriptionParam(
//                   oldPurchaseDetails: value,
//                 ),
//               )
//             : PurchaseParam(
//                 productDetails: deta,
//                 applicationUserName: await _getUIdHash(),
//               ),
//       );
//     } catch (e) {
//       debugPrint("spmething went wrong $e");
//       return false;
//     }
//   }

//   Future<(List<ProductDetails>?, GooglePlayPurchaseDetails?)> getItems(
//     Set<String> ids,
//   ) async {
//     try {
//       final res = await InAppPurchase.instance.queryProductDetails(ids);
//       if (res.error != null) return (null, null);
//       final ls = res.productDetails;
//       final oldVer = await FirestoreDb.getReceipt();
//       if (oldVer.status != UserStatus.signed || oldVer.res is! String) {
//         return (ls, null);
//       }
//       final past = await InAppPurchase.instance
//           .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
//           .queryPastPurchases(applicationUserName: await _getUIdHash());
//       final details = past.pastPurchases.firstWhereOrNull((v) {
//         final nv = v.verificationData;
//         final old = fromJsonString(oldVer as String);
//         return old.serverVerificationData == nv.serverVerificationData &&
//             v.status == PurchaseStatus.purchased;
//       });

//       return (ls, details);
//     } catch (e) {
//       debugPrint("load failed $e");
//       return (null, null);
//     }
//   }

//   ///returns an error if failed
//   // Future<String?> oldProduct() async {
//   //   try {
//   //     InAppPurchase.instance.restorePurchases(
//   //       applicationUserName: await _getUIdHash(),
//   //     );
//   //     return null;
//   //   } catch (e) {
//   //     debugPrint("load failed $e");
//   //   }
//   //   return e.toString();
//   // }

//   Future<bool> completePay(PurchaseDetails deta) async {
//     try {
//       await InAppPurchase.instance.completePurchase(deta);
//       return true;
//     } catch (e) {
//       debugPrint("something went wrong $e");
//       return false;
//     }
//   }
// }

// extension CustomSerialization on PurchaseVerificationData {
//   String toJsonString() {
//     return json.encode({
//       "source": source,
//       "local": localVerificationData,
//       "server": serverVerificationData,
//     });
//   }
// }

// PurchaseVerificationData fromJsonString(String jsonString) {
//   final data = json.decode(jsonString);
//   return PurchaseVerificationData(
//     source: data['source'],
//     localVerificationData: data['local'],
//     serverVerificationData: data['server'],
//   );
// }
