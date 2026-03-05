// import 'package:encrypter/packagemng.dart';

// class AdsProvider {
//   static final AdsProvider _instance = AdsProvider._internal();
//   factory AdsProvider() => _instance;
//   AdsProvider._internal();

//   InterstitialAd? _interstitialAd;
//   RewardedAd? _rewardedAd;
//   AppOpenAd? _appOpenAd;

//   Future<void> initialize() async {
//     if (!AppLimitHandler.showAds) return;
//     if (Get.find<NetworkController>().netStat.isFalse) return;
//     await MobileAds.instance.initialize();
//     MobileAds.instance.updateRequestConfiguration(
//       RequestConfiguration(
//         maxAdContentRating: MaxAdContentRating.ma,
//         //  Get.find<ProfileController>().profile?.adAge,
//         tagForUnderAgeOfConsent: TagForUnderAgeOfConsent.yes,
//       ),
//     );
//     // await _loadAppOpen();
//     _loadInterstitial();
//     _loadRewarded();
//   }

//   Future<InterstitialAd?> _loadInterstitial() async {
//     final completer = Completer<InterstitialAd?>();
//     try {
//       InterstitialAd.load(
//         adUnitId: AdIds.interstitial.getId,
//         request: const AdRequest(),
//         adLoadCallback: InterstitialAdLoadCallback(
//           onAdLoaded: (ad) {
//             _interstitialAd = ad;
//             completer.complete(ad);
//           },
//           onAdFailedToLoad: (error) {
//             debugPrint('Interstitial failed: $error');
//             _interstitialAd = null;
//             completer.complete();
//           },
//         ),
//       );
//     } catch (e) {
//       debugPrint("Something Went Wrong $e");
//       completer.complete();
//     }
//     return completer.future;
//   }

//   Future<RewardedAd?> _loadRewarded() async {
//     final completer = Completer<RewardedAd?>();
//     try {
//       RewardedAd.load(
//         adUnitId: AdIds.reward.getId,
//         request: const AdRequest(),
//         rewardedAdLoadCallback: RewardedAdLoadCallback(
//           onAdLoaded: (ad) {
//             _rewardedAd = ad;
//             completer.complete(ad);
//           },
//           onAdFailedToLoad: (error) {
//             debugPrint('Rewarded failed: $error');
//             _rewardedAd = null;
//             completer.complete();
//           },
//         ),
//       );
//     } catch (e) {
//       debugPrint("Something Went Wrong $e");
//       completer.complete();
//     }
//     return completer.future;
//   }

//   Future<void> _loadAppOpen() async {
//     final completer = Completer<void>();
//     try {
//       AppOpenAd.load(
//         adUnitId: AdIds.appOpen.getId,
//         request: const AdRequest(),
//         adLoadCallback: AppOpenAdLoadCallback(
//           onAdLoaded: (ad) {
//             _appOpenAd = ad;
//             completer.complete();
//           },
//           onAdFailedToLoad: (error) {
//             debugPrint('AppOpen failed: $error');
//             _appOpenAd = null;
//             completer.complete();
//           },
//         ),
//       );
//     } catch (e) {
//       debugPrint("Something Went Wrong $e");
//       completer.complete();
//     }
//     return completer.future;
//   }

//   void showInterstitial(VoidCallback onDone) async {
//     bool called = false;
//     void callDoneOnce() {
//       if (!called) {
//         called = true;
//         onDone();
//       }
//     }

//     if (!AppLimitHandler.showAds ||
//         Get.find<NetworkController>().netStat.isFalse) {
//       callDoneOnce();
//       return;
//     }
//     await showOverlay(() async {
//       final ad = _interstitialAd ?? await _loadInterstitial();
//       if (ad != null) {
//         ad.fullScreenContentCallback = FullScreenContentCallback(
//           onAdDismissedFullScreenContent: (ad) {
//             callDoneOnce();
//             AppAnalytics.trackAdView("interstitial");
//           },
//           onAdFailedToShowFullScreenContent: (ad, error) => onDone(),
//         );
//         await ad.show();
//         _interstitialAd = null;
//         _loadInterstitial();
//       } else {
//         debugPrint('Interstitial not ready');
//         _loadInterstitial();
//         callDoneOnce();
//       }
//     }, text: "Showing Interestial Ad");
//   }

//   void showRewarded(void Function(RewardItem? reward) onFinish) async {
//     if (!AppLimitHandler.showAds ||
//         Get.find<NetworkController>().netStat.isFalse) {
//       onFinish(null);
//       return;
//     }
//     await showOverlay(text: "Showing Reward Ad", () async {
//       final ad = _rewardedAd ?? await _loadRewarded();
//       if (ad != null) {
//         ad.fullScreenContentCallback = FullScreenContentCallback(
//           onAdDismissedFullScreenContent: (ad) => onFinish(null),
//           onAdFailedToShowFullScreenContent: (ad, error) => onFinish(null),
//         );
//         await ad.show(
//           onUserEarnedReward: (ad, reward) {
//             onFinish(reward);
//             AppAnalytics.trackAdView("rewarded");
//           },
//         );
//         _rewardedAd = null;
//         _loadRewarded();
//       } else {
//         debugPrint('Rewarded not ready');
//         _loadRewarded();
//         onFinish(null);
//       }
//     });
//   }

//   void showAppOpen(VoidCallback onDone) {
//     onDone();
//     return;
//     if (!AppLimitHandler.showAds ||
//         Get.find<NetworkController>().netStat.isFalse) {
//       onDone();
//       return;
//     }
//     if (_appOpenAd != null) {
//       _appOpenAd?.fullScreenContentCallback = FullScreenContentCallback(
//         onAdDismissedFullScreenContent: (ad) {
//           onDone();
//           AppAnalytics.trackAdView("appOpen");
//         },
//         onAdFailedToShowFullScreenContent: (ad, error) => onDone(),
//       );
//       _appOpenAd?.show();
//       _appOpenAd = null;
//     } else {
//       debugPrint('AppOpen not ready or already showing');
//       onDone();
//     }
//   }

//   AdWidget? getBannerWidget([AdSize size = AdSize.banner]) {
//     if (!AppLimitHandler.showAds ||
//         Get.find<NetworkController>().netStat.isFalse) {
//       return null;
//     }
//     final banner = BannerAd(
//       adUnitId: AdIds.banner.getId,
//       size: size,
//       request: const AdRequest(),
//       listener: BannerAdListener(
//         onAdFailedToLoad: (ad, error) {
//           debugPrint("Banner failed: $error");
//           ad.dispose();
//         },
//         onAdImpression: (_) => AppAnalytics.trackAdView("banner"),
//       ),
//     )..load();

//     return AdWidget(ad: banner);
//   }
// }

// //TODO temporary open ads are dissabled and content audence set to ma set to t if play reject
