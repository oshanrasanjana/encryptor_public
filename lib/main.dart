import 'package:encrypter/packagemng.dart';
import 'package:path/path.dart' as pa;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Future.wait([
  //   Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
  //   initializeService(),
  //   Workmanager().initialize(dataSyncCallback),
  // ]);
  // String? token = await FirebaseMessaging.instance.getToken();
  // debugPrint("FCM Token: $token");
  IsolationManager();
  // AppAnalytics.init();
  // FirebaseFCM.handelAppLaunches();
  Get.put(MainController());
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription? _intentDataStreamSubscription;
  @override
  void initState() {
    super.initState();
    _register();
  }

  @override
  void dispose() {
    _intentDataStreamSubscription?.cancel();
    super.dispose();
  }

  void _register() async {
    try {
      ReceiveSharingIntent.instance.getInitialMedia().then(_process);

      _intentDataStreamSubscription = ReceiveSharingIntent.instance
          .getMediaStream()
          .listen(_process);
    } catch (e) {
      debugPrint('Something Went Wrong $e');
    }
  }

  Future<void> _process(List<SharedMediaFile> value) async {
    if (value.isNotEmpty) {
      final file = value.first;
      //final f = File(file.path);
      final fileOps = FileOperations(
        // data: await f.readAsBytes(),
        filePath: file.path,
        name: pa.basename(file.path),
        end: pa.extension(file.path),
      );
      ReceiveSharingIntent.instance.reset();
      final con = Get.find<MainController>();

      ever(con.hasPassSplash, (b) async {
        if (b) {
          // AppAnalytics.trackEvent("file_shared_from _device");
          // if (!AppLimitHandler.premiumAccess) {
          //   final res = await showLimitDialog(
          //     "Access Denided",
          //     "Direct File Sharing From Device is Only Available For Premium users",
          //     "Cancelling Direct File Access",
          //     "🚧",
          //   );
          //   if (!res) return;
          // }
          con.setFileOps(fileOps);
          Get.to(() => HomePage());
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: debugDisableShadows,
      title: 'Encryptor',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 34, 34, 34),
        colorScheme: ColorScheme.dark(
          primary: const Color.fromARGB(255, 0, 94, 255),
          surface: const Color.fromARGB(255, 45, 45, 45),
          secondary: const Color.fromARGB(255, 212, 221, 240),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 34, 34, 34),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            color: Color.fromARGB(255, 236, 238, 242),
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
          titleMedium: TextStyle(
            color: Color.fromARGB(255, 212, 221, 240),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          titleSmall: TextStyle(
            color: Color.fromARGB(255, 212, 221, 240),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          labelMedium: TextStyle(
            color: Color.fromARGB(255, 39, 39, 39),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
          labelSmall: TextStyle(
            color: Color.fromARGB(255, 124, 238, 225),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      home: SplashScreen(),
    );
  }
}

