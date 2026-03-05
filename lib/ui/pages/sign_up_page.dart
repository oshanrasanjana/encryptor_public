import 'package:encrypter/packagemng.dart';

class LaunchWid extends StatefulWidget {
  const LaunchWid({super.key});

  @override
  State<LaunchWid> createState() => _LaunchWidState();
}

class _LaunchWidState extends State<LaunchWid> {
  late double width = 720;
  @override
  void initState() {
    WidgetsBinding.instance.addPersistentFrameCallback((timeStamp) {
      if (mounted) {
        width = MediaQuery.of(context).size.width;
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              const Text(
                "The Encryptor",
                style: TextStyle(
                  color: Color.fromARGB(255, 240, 246, 254),
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                "Ultimate Privacy",
                style: TextStyle(
                  color: Color.fromARGB(255, 213, 225, 246),
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          lockAnimation(),
          Center(
            child: LowRoundedButton(
              background: const Color.fromARGB(255, 229, 236, 248),
              foreground: Colors.black,
              label: "Continue",
              // image: "assets/google.png",
              maxsize: Size(Get.width * 0.8, 180),
              // isRight: false,
              onPressed: () async {
                // final stat = await showOverlay(() async {
                //   final sign = await Authentications().signInWithGoogle();
                //   if (sign.status == UserStatus.failed) return sign.error;
                //   final res = await FirestoreDb.signIn(sign.data);
                //   if (res.status == UserStatus.failed) return res.error;
                //   Get.find<ProfileController>().setProfile(res.profile);
                //   return true;
                // }, text: "Signing In");
                // if (stat is String) {
                //   showSnack(
                //     title: "Sign In Failed!",
                //     description: "Sign In Failed With error $stat",
                //     type: SnackType.failure,
                //   );
                //   return;
                // }
                // Permissionhandler.notification().then((_) {
                //   Permissionhandler.battery();
                // });
                SwipeState.liquidSwipeController.animateToPage(
                  page: 1,
                  duration: 1500,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget lockAnimation() {
    return Image.asset("assets/lock.gif", width: 300, height: 300);
  }
}
