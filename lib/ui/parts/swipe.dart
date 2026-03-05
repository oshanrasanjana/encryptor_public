import 'package:encrypter/packagemng.dart';
import 'package:liquid_swipe/liquid_swipe.dart';

class Swipe extends StatefulWidget {
  final int pnum;
  const Swipe({this.pnum = 0, super.key});

  @override
  State<Swipe> createState() => SwipeState();
}

class SwipeState extends State<Swipe> {
  static final LiquidController liquidSwipeController = LiquidController();
  @override
  Widget build(BuildContext context) {
    return ExitProtectedPage(
      isProhibited: true,
      child: Scaffold(
        body: LiquidSwipe(
          enableLoop: false,
          pages: pages,
          initialPage: widget.pnum,
          liquidController: liquidSwipeController,
          disableUserGesture: true,
          onPageChangeCallback: (v) {
            if (v == 1) SharedPref.saveLoad();
          },
        ),
      ),
    );
  }

  final pages = [const LaunchWid(), const HomePage()];
}
