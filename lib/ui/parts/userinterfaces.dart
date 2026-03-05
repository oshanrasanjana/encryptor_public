import 'package:encrypter/packagemng.dart';

class LowRoundedButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final String? image;
  final VoidCallback? onPressed;
  final Size? maxsize;
  final Color background;
  final Color foreground;
  final bool isRight;

  const LowRoundedButton({
    super.key,
    required this.label,
    this.icon,
    this.background = const Color.fromARGB(255, 38, 38, 40),
    this.foreground = const Color.fromARGB(255, 213, 217, 240),
    required this.maxsize,
    required this.onPressed,
    this.image,
    this.isRight = true,
  });

  @override
  State<LowRoundedButton> createState() => _LowRoundedButtonState();
}

class _LowRoundedButtonState extends State<LowRoundedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _animation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          backgroundColor: widget.background,
          minimumSize: const Size(100.0, 50.0),
          maximumSize: widget.maxsize,
        ),
        onPressed: () {
          if (widget.onPressed == null) return;
          _animationController.forward().then((_) {
            _animationController.reverse().then((_) {
              widget.onPressed?.call();
            });
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            if (!widget.isRight)
              ?_iconImageProvider(widget.icon, widget.image, widget.foreground),
            Text(
              widget.label,
              style: TextStyle(
                color: widget.foreground,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (widget.isRight)
              ?_iconImageProvider(widget.icon, widget.image, widget.foreground),
          ],
        ),
      ),
    );
  }
}

Widget? _iconImageProvider(IconData? icon, String? image, Color? foreground) {
  if (icon != null) {
    return Icon(icon, color: foreground, size: 24);
  }
  if (image != null) {
    return Image.asset(image, width: 24);
  }
  return null;
}

class UserInt {
  //handles showing a rating dialog and calling function to handle results
  // static Future<T> showRating<T>() async {
  //   int rating = 1;
  //   return await Get.dialog(
  //     barrierDismissible: true,

  //     SlideRatingDialog(
  //       onRatingChanged: (value) {
  //         rating = value;
  //       },
  //       buttonOnTap: () {
  //         Get.backM();
  //         startRating(rating);
  //       },
  //       ratingBarBackgroundColor: const Color.fromARGB(255, 230, 242, 254),
  //       pointerWidget: Container(
  //         width: 60,
  //         height: 60,
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(60.0),
  //           color: const Color.fromARGB(255, 44, 44, 44),
  //           border: Border.all(
  //             color: const Color.fromARGB(255, 255, 255, 255),
  //             width: 3,
  //           ),
  //         ),
  //         alignment: Alignment.center,
  //         child: Image.asset(
  //           "assets/images/star_selected.png",
  //           package: 'slide_rating_dialog',
  //           height: 38.0,
  //           width: 38.0,
  //         ),
  //       ),
  //       backgroundColor: Get.theme.colorScheme.surface.withValues(alpha: 0.9),
  //       buttonColor: Get.theme.colorScheme.primary,
  //       buttonTitle: "Rate Us!",
  //       textColor: const Color.fromARGB(255, 230, 242, 254),
  //       opacity: 0.65,
  //       positionList: const [10, 74, 138, 202, 261],
  //       yOffset: 2,
  //     ),
  //   );
  // }

  static Future<T> showAppDialog<T>(
    String title, {
    bool showCancel = true,
    SnackType? type,
    FutureOr<Object>? onOk,
    String? body,
    Widget? child,
    String okButton = "Ok",
    String cancelButton = "Cancel",
    Object cancelVal = false,
    bool showButtons = true,
  }) async {
    assert(body != null || child != null, "Either Body or Child is required");
    assert(
      body == null || child == null,
      "Both Body and Child cant be provided at the same time",
    );
    return await Get.dialog(
      AlertDialog(
        backgroundColor: Get.theme.colorScheme.surface.withAlpha(220),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: type?.color ?? Color.fromARGB(255, 240, 246, 254),
          ),
          textAlign: TextAlign.center,
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            ?child,
            if (body != null)
              Text(
                body,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 203, 206, 210),
                ),
              ),
            if (showButtons)
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () async {
                      Object? res;
                      if (onOk is Future<Object> Function()) {
                        res = await onOk.call();
                      } else if (onOk is VoidCallback) {
                        onOk.call();
                      } else if (onOk is dynamic Function()) {
                        res = onOk.call();
                      }
                      Get.backM(result: res);
                    },
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                    ),
                    child: Text(
                      okButton,
                      style: TextStyle(
                        fontSize: 16,
                        color: Get.theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  if (showCancel)
                    TextButton(
                      onPressed: () => Get.backM(result: cancelVal),
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(8),
                        ),
                      ),
                      child: Text(
                        cancelButton,
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 179, 181, 183),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class CheckBoxS extends StatefulWidget {
  final Function(bool) onChnange;
  const CheckBoxS({required this.onChnange, super.key});

  @override
  State<CheckBoxS> createState() => _CheckBoxSState();
}

class _CheckBoxSState extends State<CheckBoxS> {
  bool dontShow = false;
  @override
  Widget build(BuildContext context) {
    return Checkbox(
      checkColor: Colors.amber,
      focusColor: const Color.fromARGB(255, 51, 51, 51),
      value: dontShow,
      side: const BorderSide(color: Colors.black, width: 3),
      onChanged: (val) {
        setState(() {
          dontShow = !dontShow;
        });
        widget.onChnange(dontShow);
      },
    );
  }
}

class ButtonAnimator extends StatefulWidget {
  final Widget child;
  final FutureOr<VoidCallback>? callback;
  final String? overlayText;
  final Widget? overlayChild;
  final bool inside;
  final bool noOverlay;

  ///[action] is the action name performed when the button is pressed and it is
  ///required for analitical data collection
  final String? action;
  const ButtonAnimator({
    super.key,
    required this.child,
    this.callback,
    this.overlayText,
    this.overlayChild,
    this.inside = false,
    this.noOverlay = false,
    this.action,
  })  : assert(
          noOverlay ||
              callback is! Future Function() ||
              (overlayText != null || overlayChild != null),
          "If the callback is a Future, you must provide either overlayText or overlayChild, unless noOverlay is true.",
        ),
        assert(
          callback == null || action != null,
          "When onPressed != null, action must not be null",
        );

  @override
  State<ButtonAnimator> createState() => _ButtonAnimatorState();
}

class _ButtonAnimatorState extends State<ButtonAnimator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool longPressing = false;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Durations.short3,
    );
    _animation = Tween(begin: 1.0, end: widget.inside ? 0.95 : 1.05)
        .animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      // onTapDown: (d) => setState(() => tapping = true),
      // onTapCancel: () => setState(() => tapping = false),
      // onTapUp: (d) => setState(() => tapping = false),
      onLongPressStart: (d) {
        _controller.forward();
        setState(() => longPressing = true);
      },
      onLongPressEnd: (details) {
        if (longPressing) {
          _controller.reverse();
          setState(() => longPressing = false);
          onTap();
        }
      },
      onLongPressMoveUpdate: (d) {
        final op = d.offsetFromOrigin;
        if (op.dx + op.dy > 50 || op.dx + op.dy < -50) {
          _controller.reverse();
          setState(() => longPressing = false);
        }
      },
      child: Opacity(
        opacity: longPressing ? 0.8 : 1,
        child: ScaleTransition(
          scale: _animation,
          child: widget.child,
        ),
      ),
    );
  }

  void onTap() async {
    if (widget.callback == null) return;
    await _controller.forward();
    await _controller.reverse();
    if (widget.action != null) {
     // final txt = widget.action!;
     // AppAnalyzemanager.logButtonPressed(txt);
    }
    functionMaker(
      widget.callback,
      widget.overlayText,
      widget.overlayChild,
      widget.noOverlay,
    );
  }
}