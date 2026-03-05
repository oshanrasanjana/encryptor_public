import 'package:encrypter/packagemng.dart';

class MainController extends GetxController with GetTickerProviderStateMixin {
  RxBool isDragging = false.obs;
  Rxn<FileOperations> enRes = Rxn();
  Rxn<FileOperations> rawRes = Rxn();
  Rxn<FileOperations> currentFile = Rxn();
  Rxn<FileOperations> successFile = Rxn();
  RxDouble textInHeight = 100.0.obs;
  late TabController tabBar;
  RxBool isEncrypt = true.obs;
  RxBool isOld = false.obs;
  RxBool isbackground = false.obs;
  RxnString passcode = RxnString();
  final pc = TextEditingController();
  RxBool isHidden = true.obs;
  RxBool hasPassSplash = false.obs;
  bool oldOwner = false;
  RxnString image = RxnString();

  @override
  void onInit() {
    super.onInit();
    tabBar = TabController(vsync: this, length: 2, initialIndex: 0)
      ..addListener(() {
        isEncrypt.value = tabBar.index == 0;
        isOld.value = false;
      });
    everAll([enRes, rawRes], (_) {
      currentFile.value = enRes.value ?? rawRes.value;
    });
    ever(currentFile, (f) {
      if (f != null) {
        successFile.value = null;
      } else {
        passcode.value = null;
        pc.clear();
      }
    });
    ever(passcode, (s) {
      if (s != pc.text) {
        pc.text = passcode.value ?? "";
      }
    });
  }

  void settab() => tabBar.animateTo(enRes.value != null ? 1 : 0);

  void setFileOps(FileOperations? res) {
    if (res != null) {
      if (res.end == ".enc") {
        enRes.value = res;
      } else {
        rawRes.value = res;
      }
    }
  }

  void setSuccessOps(FileOperations? res) {
    if (res != null) {
      successFile.value = res;
    }
  }

  void resetAllvalue() {
    enRes.value = null;
    rawRes.value = null;
    currentFile.value = null;
    textInHeight.value = 100;
    isOld.value = false;
    isbackground.value = false;
  }
}

// class ProfileController extends GetxController {
//   final Rxn<Profile> _profile = Rxn();
//   bool _isExpired = true; //Set as Default
//   Profile? get profile => _profile.value;
//   void setProfile(Profile? pro) => _profile.value = pro;
//   bool get isSubscribed => _profile.value?.isSubscribe ?? false;
//   bool get isPremium => _profile.value?.isPremium ?? false;
//   bool get isExpired =>
//       _isExpired ||
//       (DateTime.now()
//               .difference(
//                 _profile.value?.createdTime ??
//                     DateTime.now().subtract(Duration(days: 1)),
//               )
//               .inDays) >=
//           1;

//   void activatePremium({bool val = true, isSubscribed = false}) {
//     _profile.update((p) {
//       p?.isPremium = val;
//       p?.isSubscribe = !val ? false : isSubscribed;
//     });
//     _profile.refresh();
//     // FirestoreDb.setProfile(_profile.value!);
//   }

//   void setAget(DateTime t) {
//     _profile.update((p) {
//       p?.birthday = t.toIso8601String();
//     });
//     _profile.refresh();
//     AdsProvider().initialize();
//   }

//   @override
//   void onInit() {
//     super.onInit();
//     ever(_profile, (p) {
//       if (p != null) {
//         if (Get.put(MainController()).oldOwner && !p.isPremium) {
//           _profile.update((p) => p?.isPremium = true);
//         }
//         FirestoreDb.setProfile(p);
//       }
//     });
//   }

//   Future<void> initialize() async {
//     // _isExpired = await SharedPref.getExpire();
//     final prof = await FirestoreDb.getProfile();
//     _profile.value = prof.profile;
//   }
// }

// class PurchaseController extends GetxController {
//   Rx<LimitHandler> usage = LimitHandler().obs;

//   RxnString error = RxnString();
//   Rx<UserStatus> isLoading = UserStatus.signedout.obs;

//   final bouncer = MyDebouncer(delay: Duration(seconds: 1));

//   Rxn<List<ProductDetails>> data = Rxn();

//   GooglePlayPurchaseDetails? currentProduct;

//   ProductDetails? get getSelectedPkg =>
//       data.value?.firstWhereOrNull((it) => it.id == package.value?.data.id);

//   Rxn<Packages> package = Rxn();

//   String get getLP => getSelectedPkg?.price ?? "Na";

//   String getLPFor(String id) =>
//       data.value?.firstWhereOrNull((it) => it.id == id)?.price ?? "Na";

//   ProductDetails? getPkg(String id) =>
//       data.value?.firstWhereOrNull((it) => it.id == id);

//   Future<void> loadPacks() async {
//     debugPrint("Purchase Load Initialized ${DateTime.now().toString()}");
//     if (isLoading.value == UserStatus.signed) return;
//     isLoading.value = UserStatus.signedout;
//     error.value = null;
//     try {
//       final (itm, old) = await Purchase().getItems(
//         Packages.values.map((p) => p.data.id).toSet(),
//       );
//       if (itm == null) {
//         error.value =
//             "Packages Loading Failed, Please Check Your Internet Connection and try Again";
//         showSnack(
//           title: "Ooops!",
//           description: error.value!,
//           type: SnackType.failure,
//         );
//         isLoading.value = UserStatus.failed;

//         return;
//       }
//       if (itm.isEmpty) {
//         error.value = "No Packages Found On Server Please Try Again later";
//         showSnack(
//           title: "No packages Found",
//           description: error.value!,
//           type: SnackType.warning,
//         );
//         isLoading.value = UserStatus.failed;
//         return;
//       }
//       data.value = itm;
//       currentProduct = old;
//       isLoading.value = UserStatus.signed;
//     } catch (e) {
//       error.value = "Something Went Wrong While Fetching packages";
//       showSnack(
//         title: "Oh No",
//         description: error.value!,
//         type: SnackType.failure,
//       );
//       debugPrint("something Went Wrong $e");
//       isLoading.value = UserStatus.failed;
//     }
//   }

//   Future<void> initialize() async {
//     if (AppLimitHandler.premiumAccess) return;
//     if (Get.find<NetworkController>().netStat.isFalse) {
//       isLoading.value = UserStatus.failed;
//       error.value = "No Internet Connection";
//     } else {
//       Future.microtask(() => loadPacks());
//     }
//     usage.value = await SharedPref.getUsage();
//     ever(usage, (us) {
//       SharedPref.saveUsage(us);
//     });
//   }
// }

// class NetworkController extends GetxController {
//   RxBool netStat = true.obs;
//   @override
//   void onInit() {
//     _startNetwork();
//     super.onInit();
//   }

//   void _startNetwork() {
//     checkStat();
//     Connectivity().onConnectivityChanged.listen((result) {
//       netStat.value = result[0] != ConnectivityResult.none;
//     });
//   }

//   void checkStat() {
//     Connectivity().checkConnectivity().then((result) {
//       netStat.value = result[0] != ConnectivityResult.none;
//     });
//   }
// }


//TODO : set isExpired to true