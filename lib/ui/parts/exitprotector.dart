import 'package:encrypter/packagemng.dart';

class ExitProtectedPage extends StatefulWidget {
  final bool isInternal;
  final bool isProhibited;
  final Widget child;

  ///only work in internal mode
  final String? message;
  const ExitProtectedPage({
    required this.child,
    super.key,
    this.isInternal = false,
    this.isProhibited = false,
    this.message,
  });

  @override
  State<ExitProtectedPage> createState() => _ExitProtectedPageState();
}

class _ExitProtectedPageState extends State<ExitProtectedPage> {
  DateTime? _lastPressed;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // block auto-pop
      onPopInvokedWithResult: (didPop, res) async {
        // AppAnalyzemanager.logButtonPressed("back_press_${Get.currentRoute}");
        if (didPop) return;

        if (widget.isProhibited) {
          showSnack(
            title: "Exit App!",
            description: "Exiting the App is Prohibitted In This Page",
            type: SnackType.failure,
          );
          return;
        }

        final now = DateTime.now();
        final warn =
            _lastPressed == null ||
            now.difference(_lastPressed!) > Duration(seconds: 5);

        if (warn && !widget.isInternal) {
          _lastPressed = now;
          showSnack(
            title: "Exit App!",
            description: "Please press Again to Exit",
            type: SnackType.warning,
          );
          return;
        }

        final confirmed = await UserInt.showAppDialog(
          widget.isInternal ? "Leave This Page!" : "Exit App !",
          body:
              widget.message ??
              "Are you sure you want to Exit ${widget.isInternal ? "this Page" : "the App"}?",
          okButton: "Exit Now",
          onOk: () => Get.backM(result: true),
        );

        if (confirmed == true) {
          // AppAnalyzemanager.logButtonPressed(
          //     "back_press_confirm_${Get.currentRoute}");
          if (widget.isInternal) {
            Get.backM(result: res);
          } else {
            SystemNavigator.pop();
          }
        } else {
          // AppAnalyzemanager.logButtonPressed(
          //     "back_press_cancel_${Get.currentRoute}");
        }
      },
      child: widget.child,
    );
  }
}
