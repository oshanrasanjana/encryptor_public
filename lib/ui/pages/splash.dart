import 'package:encrypter/packagemng.dart';
// import 'package:cloud_firestore/cloud_firestore.dart' as fire;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  // final _prov = AdsProvider();
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    initApp();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _controller.forward();

    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _animation,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      context.mediaQuerySize.width * 0.07,
                    ),
                    child: Image.asset(
                      'assets/logo.png',
                      width: context.mediaQuerySize.width * 0.38,
                      height: context.mediaQuerySize.width * 0.38,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 25,
            left: 0,
            right: 0,
            child: Center(
              child: FadeTransition(
                opacity: _animation,
                child: Text(
                  "Dream technologies 2026",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void initApp() async {
    await Future.wait([_loadPlugins(), Future.delayed(Duration(seconds: 4))]);
    // final main = Get.find<MainController>();
    // _prov.showAppOpen(() async {
    //   if (AppLimitHandler.premiumAccess) {
    //     Get.off(() => PremiumPage());
    //     await Future.delayed(Duration(seconds: 3));
    //   }
    //   final load = await SharedPref.getLoad();
    //   final signed = Authentications().isSigned();
    //   if (!signed && load) {
    //     Get.offAll(() => LaunchWid());
    //     AppAnalytics.trackRecurrentOpen();
    //     main.oldOwner = true;
    //   }
    //   if (load) {
    //     Get.offAll(() => HomePage());
    //     AppAnalytics.trackRecurrentOpen();
    //   } else {
    //     Get.off(() => Swipe());
    //     AppAnalytics.trackFirstOpen();
    //   }
    //   main.hasPassSplash.value = true;
    // });
    final load = await SharedPref.getLoad();
    if (load) {
      Get.offAll(() => HomePage());
    } else {
      Get.offAll(() => Swipe());
    }
  }

  Future<void> _loadPlugins() async {
    WidgetsFlutterBinding.ensureInitialized();
    // Authentications();
    // await _loadController();

    // final prof = Get.find<ProfileController>();
    // if (AppLimitHandler.showAds && prof.profile?.birthday == null) {
    //   await Get.to(() => AgeScreen());
    // }
    await NotificationManager.initialize();
    //  Future.wait([ _prov.initialize()]);
    // FirebaseFirestore.instance.settings = const fire.Settings(
    //   persistenceEnabled: true,
    //   cacheSizeBytes: fire.Settings.CACHE_SIZE_UNLIMITED,
    // );
    // FirebaseFirestore.instance
    //     .persistentCacheIndexManager()
    //     ?.enableIndexAutoCreation();
  }

  // Future<void> _loadController() async {
  //   Get.put(NetworkController());
  //   await Get.put(ProfileController()).initialize();
  //   await Get.put(PurchaseController()).initialize();
  // }
  // }

  //TODO:age screen disabled
}
