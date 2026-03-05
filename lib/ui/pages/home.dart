import 'dart:io';

import 'package:encrypter/packagemng.dart';

class HomePage extends StatefulWidget {
  final String title;
  const HomePage({super.key, this.title = "The Encryptor"});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final _scroller = ScrollController();
  late AnimationController _animationController;
  late AnimationController _animationController2;
  late Animation<double> _animation;
  late Animation<double> _animation2;
  final _controller = Get.find<MainController>();
  // final _profile = Get.find<ProfileController>();
  // final _purchase = Get.find<PurchaseController>();
  TextEditingController textCont = TextEditingController();
  // final _prov = AdsProvider();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animationController2 = _animationController;
    _animation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animation2 = _animation;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // if (Authentications().isSigned()) {
      //   _handleDialog();
      _controller.settab();
      // }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // void _handleDialog() async {
  //   final val = await SharedPref.getShowedFree();
  //   if (val || !AppLimitHandler.showAds || _profile.isPremium) {
  //     return;
  //   }
  //   // await UserInt.showAppDialog(
  //   //   "You’ve got Full Access!🎉",
  //   //   body:
  //   //       "Enjoy all features of the Encryptor App for the next 24 hours — no ads, no limits. Have fun! 🔐✨",
  //   //   type: SnackType.success,
  //   //   showCancel: false,
  //   // );
  //   // scheduleATask("endFreeVersion");
  //   scheduleATask("updateUsage", frequency: Duration(days: 365));

  //   await UserInt.showAppDialog(
  //     "Old User",
  //     body:
  //         "If You've Purchased Encryptor Before please Submit a Screenshot of 'Purchase Reciept from Google' on 'Purchase Page' after Free Trial Ended in 24 Hours to Regain Full Access",
  //     type: SnackType.success,
  //     showCancel: false,
  //     okButton: "Got It",
  //   );
  //   await SharedPref.saveShowedFree();
  // }

  @override
  Widget build(BuildContext context) {
    return ExitProtectedPage(
      child: Obx(
        () => Scaffold(
          appBar: AppBar(
            title: Row(
              spacing: 4,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Color.fromARGB(255, 240, 246, 254),
                  ),
                ),
                // if (AppLimitHandler.premiumAccess)
                //   Row(
                //     spacing: 4,
                //     children: [
                //       Container(
                //         width: 8,
                //         height: 8,
                //         decoration: BoxDecoration(
                //           color: Get.theme.colorScheme.primary,
                //           shape: BoxShape.circle,
                //         ),
                //       ),
                //       Text(
                //         "Incognito Pro",
                //         style: TextStyle(
                //           color: Get.theme.colorScheme.primary,
                //           fontSize: 12,
                //           fontWeight: FontWeight.w500,
                //         ),
                //       ),
                //     ],
                //   ),
              ],
            ),
            backgroundColor: Colors.transparent,
            // actions: [
            //   // if (!AppLimitHandler.premiumAccess)
            //   //   IconButton(
            //   //     onPressed: () => Get.to(() => PaymentPage()),
            //   //     icon: Image.asset("assets/value.png", width: 30),
            //   //   ),
            //   IconButton(
            //     onPressed: () => UserInt.showRating(),
            //     icon: Icon(
            //       Icons.star_outline_outlined,
            //       color: Get.theme.colorScheme.primary,
            //       size: 30,
            //     ),
            //   ),
            //   const SizedBox(width: 10),
            // ],
          ),
          body: bodyView(),
        ),
      ),
    );
  }

  Widget bodyView() {
    //height=Get.height * 0.1;
    final fNode = FocusNode();
    final debounser = MyDebouncer(delay: Duration(seconds: 2));
    return SingleChildScrollView(
      controller: _scroller,
      padding: const EdgeInsets.only(top: 20),
      child: Obx(
        () => Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TabBar(
              controller: _controller.tabBar,
              dividerHeight: 0,
              padding: EdgeInsets.all(0),
              splashBorderRadius: BorderRadius.circular(12),
              tabs: [
                Tab(text: 'Encryption'),
                Tab(text: 'Decryption'),
              ],
            ),
            //text input area
            if (_controller.isEncrypt.value)
              Stack(
                children: [
                  Obx(
                    () => Container(
                      width: Get.width * 0.9,
                      height: _controller.textInHeight.value,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        color: Theme.of(
                          context,
                        ).colorScheme.surface.withValues(alpha: 0.9),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          focusNode: fNode,
                          onTap: () =>
                              _controller.textInHeight.value = Get.height * 0.2,
                          controller: textCont,
                          onChanged: (value) {
                            debounser.call(() async {
                              FileOperations()
                                  .fromData(
                                    Uint8List.fromList(utf8.encode(value)),
                                    "textInput.txt",
                                  )
                                  .then((v) {
                                    _controller.currentFile.value = v;
                                  });
                              fNode.unfocus();
                              _controller.textInHeight.value = 100;
                            });
                          },
                          maxLines: null,
                          expands: true,
                          decoration: InputDecoration(
                            hintText: 'Enter your text here',
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(8.0),
                            hintStyle: Theme.of(context).textTheme.titleSmall,
                          ),
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 5,
                    child: IconButton(
                      onPressed: () {
                        textCont.clear();
                        _controller.currentFile.value = null;

                        showSnack(
                          title: 'Cleaned!',
                          description: 'The Text Has Been Wiped Out',
                          type: SnackType.success,
                        );
                      },
                      icon: Icon(
                        Icons.cleaning_services_rounded,
                        color: Colors.white60,
                      ),
                    ),
                  ),
                ],
              ),
            // DropRegion(
            //   formats: Formats.standardFormats,
            //   onDropOver: (drop) async {
            //     debugPrint("Drag Event Drop Over ${drop.toString()}");
            //     return DropOperation.copy;
            //   },
            //   hitTestBehavior: HitTestBehavior.opaque,
            //   onPerformDrop: (drop) async {
            //     debugPrint("Drag Event Drop ${drop.toString()}");

            //     final datareader = drop.session.items.first.dataReader;
            //     if (datareader != null) {
            //       final format = datareader
            //           .getFormats(Formats.standardFormats)[0] as FileFormat;
            //       datareader.getFile(
            //         format,
            //         (value) async {
            //           final size = value.fileSize ?? 0;
            //           debugPrint("file size is $size");
            //           if (size == 0 || size > 52428800) {
            //             showSnack(
            //               title: 'File is Large!',
            //               description: 'The File Exceeded 50Mb',
            //               type: SnackType.success,
            //             );
            //             return;
            //           }
            //           final name = value.fileName;
            //           final data = await value.readAll();
            //         },
            //       );
            //     }
            //   },
            //   onDropEnter: (event) {
            //     debugPrint("Drag Event Drop Enter${event.toString()}");
            //     _controller.isDragging.value = true;
            //   },
            //   child: Obx(
            //     () => _controller.isDragging.value
            //         ? SizedBox(
            //             width: Get.width * 0.9,
            //             height: Get.height * 0.25,
            //             child: DottedBorder(
            //               options: RoundedRectDottedBorderOptions(
            //                 radius: Radius.circular(12),
            //                 dashPattern: const [1, 10, 3],
            //                 color: Colors.black,
            //                 strokeWidth: 4,
            //               ),
            //               child: Center(
            //                 child: Text(
            //                   "Drop Here !",
            //                   style: Theme.of(context).textTheme.titleMedium,
            //                 ),
            //               ),
            //             ),
            //           )
            //         : Container(
            //             width: Get.width * 0.9,
            //             height: 200,
            //             color: Colors.amber,
            //           ),
            //   ),
            // ),
            //upload area
            GestureDetector(
              onTap: () async {
                if (_controller.currentFile.value != null) {
                  return;
                }
                await _animationController.forward();
                await _animationController.reverse();
                await uploadFile().then((res) {
                  if (res == null) {
                    showSnack(
                      title: "Upload Cancelled!",
                      description: "You've Cancelled the Upload Operation",
                      type: SnackType.warning,
                    );
                    return;
                  }
                  _controller.currentFile.value = res;
                });
              },
              child: _uploadWidget(),
            ),
            if (!_controller.isEncrypt.value)
              SizedBox(
                width: Get.width * 0.95,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Checkbox(
                      value: _controller.isOld.value,
                      onChanged: (v) => _controller.isOld.value = v ?? false,
                    ),
                    Expanded(
                      child: Text(
                        "Tick if Encrypted With Old Excryptor App (Below V3)",
                        maxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),

            ///password
            SizedBox(
              width: Get.width * 0.9,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      width: Get.width * 0.9,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        color: Theme.of(
                          context,
                        ).colorScheme.surface.withValues(alpha: 0.9),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _controller.pc,
                                  obscureText: _controller.isHidden.value,
                                  decoration: InputDecoration(
                                    labelText: _controller.isOld.value
                                        ? "Sec Key"
                                        : "Password",
                                    hintText: _controller.isEncrypt.value
                                        ? 'Enter a Strong password'
                                        : _controller.isOld.value
                                        ? "Enter your Old Sec Key"
                                        : "Enter the Exact password Used to Encrypt",
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.all(8.0),
                                    hintStyle: Theme.of(
                                      context,
                                    ).textTheme.titleSmall,
                                    labelStyle: Theme.of(
                                      context,
                                    ).textTheme.titleSmall,
                                  ),
                                  style: Theme.of(context).textTheme.titleSmall,
                                  onChanged: (v) =>
                                      _controller.passcode.value = v,
                                  onSubmitted: (v) =>
                                      _controller.passcode.value = v,
                                ),
                              ),
                              IconButton(
                                onPressed: _controller.isHidden.toggle,
                                icon: Icon(
                                  _controller.isHidden.value
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.white60,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (!_controller.isEncrypt.value && _controller.isOld.value)
                    Container(
                      width: 65,
                      margin: EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(13),
                        ),
                        color: Get.theme.colorScheme.surface,
                      ),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: GestureDetector(
                          onTap: () async {
                            await _animationController2.forward();
                            await _animationController2.reverse();
                            final key = await FileOperations.readKeyOld();
                            if (key != null) {
                              showSnack(
                                title: 'Congrats!',
                                description: 'Key Uploading Succeeded ',
                                type: SnackType.success,
                              );
                              _controller.passcode.value = key;
                              _decyptInit();
                            } else {
                              showSnack(
                                title: 'Oh!',
                                description:
                                    'Uploading Failed or Cancelled If you need Help Please Contact Dream Technologies',
                                type: SnackType.failure,
                              );
                            }
                          },
                          child: Center(
                            child: ScaleTransition(
                              scale: _animation2,
                              child: const Icon(
                                Icons.file_upload_rounded,
                                size: 40,
                                color: Color.fromARGB(255, 213, 217, 240),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              width: Get.width * 0.95,
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Checkbox(
                    value: _controller.isbackground.value,
                    onChanged: (v) async {
                      // AppAnalytics.trackEvent(
                      //   "home_background_checkbox_toggle_try",
                      // );
                      // final val = v ?? false;
                      // if (val && !AppLimitHandler.premiumAccess) {
                      //   AppAnalytics.trackEvent(
                      //     "home_background_checkbox_toggle_denied",
                      //   );
                      //   final res = await showLimitDialog(
                      //     "Access Denided",
                      //     "This Feature is Only Available For Premium users",
                      //     "Cancelling Setting Background Operation",
                      //     "🚧",
                      //   );
                      //   if (!res) return;
                      // }
                      _controller.isbackground.value = v ?? false;
                    },
                  ),
                  Expanded(child: Text("Tick to Run On Background")),
                ],
              ),
            ),
            //main button
            LowRoundedButton(
              label:
                  "${_controller.isbackground.value ? "Background" : "Quick"} ${_controller.isEncrypt.value ? "Encrypt" : "Decrypt"}",
              icon: Icons.lock_outline_rounded,
              maxsize: Size(Get.width * 0.9, 80),
              foreground: Colors.white,
              background: Get.theme.colorScheme.primary,
              onPressed: () async {
                // AppAnalytics.trackEvent(
                //   "home_${_controller.isEncrypt.value ? "encrypt" : "decrypt"}_button_pressed",
                // );
                if (_controller.passcode.value == null) {
                  showSnack(
                    title: "Error!",
                    description: "Password Can't Be Empty",
                    type: SnackType.warning,
                  );
                  return;
                }
                if (_controller.currentFile.value == null) {
                  showSnack(
                    title: "Error!",
                    description: "File Can't Be Empty",
                    type: SnackType.warning,
                  );
                  return;
                }
                // bool encrypt = _controller.isEncrypt.value;

                // if (encrypt &&
                //     _purchase.usage.value.isNoEncrypt &&
                //     !AppLimitHandler.freeTextEncryption(
                //       _controller.currentFile.value,
                //     )) {
                //   AppAnalytics.trackEvent("home_encrypt_quota_exceeded");
                //   final res = await showLimitDialog(
                //     "Quota Exceeded",
                //     "Your Quota for File Encryptions has Ended",
                //     "Cancelling Encryption task",
                //     "💔",
                //     true,
                //   );
                //   if (!res) return;
                // }
                // if (!encrypt &&
                //     _purchase.usage.value.isNoDecrypt &&
                //     !AppLimitHandler.premiumAccess) {
                //   AppAnalytics.trackEvent("home_decrypt_quota_exceeded");
                //   final res = await showLimitDialog(
                //     "Quota Exceeded",
                //     "Your Quota for File Decryptions has Ended",
                //     "Cancelling Decryption task",
                //     "💔",
                //     true,
                //   );
                //   if (!res) return;
                // }

                await _controller.currentFile.value?.loadData();
                _controller.currentFile.update((op) {
                  op?.encryptionKey = _controller.passcode.value;
                });

                if (_controller.isEncrypt.value) {
                  _encryptData();
                } else {
                  _decyptInit();
                }
              },
            ),
            if (_controller.successFile.value != null)
              SizedBox(
                width: Get.width * 0.9,
                child: Column(
                  spacing: 8,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Encrypted File",
                        style: Get.textTheme.labelMedium?.copyWith(
                          color: const Color.fromARGB(255, 239, 240, 249),
                        ),
                      ),
                    ),
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                      tileColor: Color.fromARGB(185, 39, 90, 60),
                      title: Text(
                        "${_controller.successFile.value!.name ?? "Encrypted File"}.enc",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              _controller.successFile.value!.download(true);
                            },
                            icon: Icon(
                              Icons.download_outlined,
                              color: Get.theme.colorScheme.secondary,
                              size: 25,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              _controller.successFile.value?.share(true);
                            },
                            icon: Icon(
                              Icons.share_outlined,
                              color: Get.theme.colorScheme.secondary,
                              size: 25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            // ConstrainedBox(
            //   constraints: BoxConstraints(
            //     maxHeight: Get.height >= 880 ? 120 : 60,
            //   ),
            //   child: _prov.getBannerWidget(
            //     Get.height >= 880 ? AdSize.largeBanner : AdSize.banner,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Container _uploadWidget() {
    return Container(
      width: Get.width * 0.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Get.theme.colorScheme.surface.withValues(alpha: 0.9),
      ),
      child: Obx(
        () => Column(
          children: [
            Visibility(
              visible: _controller.isEncrypt.value,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Or Upload A File",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      " (Size Upto 100MB)",
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ),
            ScaleTransition(
              scale: _animation,
              child: SizedBox(
                height: Get.width * 0.4,
                child: Icon(
                  Icons.upload_file_outlined,
                  size: 60,
                  color: _controller.currentFile.value != null
                      ? Colors.white30
                      : Colors.white60,
                ),
              ),
            ),
            if (_controller.currentFile.value != null)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Divider(thickness: 2, indent: 10, endIndent: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.file_present_rounded,
                              color: Colors.white70,
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: Get.width * 0.5,
                              child: Text(
                                _controller.currentFile.value?.name ??
                                    "NoNameFile.undefined",
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () {
                            textCont.clear();
                            _controller.currentFile.value = null;
                          },
                          child: const Icon(
                            Icons.delete_outline_outlined,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FutureBuilder(
                    future: File(
                      _controller.currentFile.value!.filePath!,
                    ).length(),
                    builder: (context, asyncSnapshot) {
                      final len = asyncSnapshot.data ?? 0;
                      final mb = double.parse(
                        (len / (1024 * 1024)).toStringAsFixed(2),
                      );
                      return Padding(
                        padding: const EdgeInsets.only(left: 40),
                        child: SizedBox(
                          width: Get.width * 0.9,
                          child: RichText(
                            text: TextSpan(
                              text: "File Size : $mb MB ",
                              style: Theme.of(context).textTheme.titleSmall,
                              children: [
                                if (mb > 30.0)
                                  TextSpan(
                                    text: "( Backgrounding Recommended )",
                                    style: TextStyle(color: Colors.redAccent),
                                  ),
                                if (mb < 5.0)
                                  TextSpan(
                                    text:
                                        "( Quick ${_controller.isEncrypt.value ? "En" : "De"}cryption Recommended )",
                                    style: TextStyle(color: Colors.greenAccent),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _encryptData() {
    showOverlay(() async {
      if (_controller.currentFile.value != null) {
        try {
          if (_controller.isbackground.value) {
            final res = await startBackgroundTask(
              'startBgtask',
              ServiceData(
                t: BackgroundSerType.encryption,
                fileOps: _controller.currentFile.value!,
              ),
            );
            if (!res) return;
            _controller.resetAllvalue();
            textCont.clear();
            // if (!AppLimitHandler.premiumAccess) {
            //   _purchase.usage.update((us) {
            //     us?.encryptions += 1;
            //   });
            // }
            showSnack(
              title: 'Task Backgrounded!',
              description: "We Will Notify you When the Decryption is Done",
              type: SnackType.success,
            );
            return;
          }
          final (res, error) = await _controller.currentFile.value!.encryptData(
            ServicesBinding.rootIsolateToken,
          );
          if (res == null) {
            showSnack(
              title: 'Encryption Failed!',
              description: 'Something Went Wrong While Encrypting $error',
              type: SnackType.failure,
            );
            return;
          }
          _controller.successFile.value = res;
          _scroller.scrollToEnd();
          showSnack(
            title: 'Encryption Succeded!',
            description: "Whoa! You'r Data Is Now Encrypted",
            type: SnackType.success,
          );
          // if (!AppLimitHandler.freeTextEncryption(
          //   _controller.currentFile.value,
          // )) {
          //   _purchase.usage.update((us) {
          //     us?.encryptions += 1;
          //   });
          // }
          _controller.resetAllvalue();
          textCont.clear();
        } catch (e) {
          showSnack(
            title: 'Encryption Failed!',
            description:
                'Something Went Wrong With A Exception $e :Contact Dream Technologies For support',
            type: SnackType.failure,
          );
          debugPrint('Something Went Wrong $e');
        }
      } else {
        showSnack(
          title: 'Oh!',
          description:
              'Check Input : Your Text Input Or Uploaded File may Empty ',
          type: SnackType.warning,
        );
      }
    }, text: "Encrypting Data");
  }

  void _decyptInit() {
    showOverlay(() async {
      try {
        String? key = _controller.passcode.value;
        if (key == null || key.isEmpty) {
          showSnack(
            title: 'Oh!',
            description: "Password Can't be Empty",
            type: SnackType.warning,
          );
          return;
        }

        if (_controller.isbackground.value) {
          final res = await startBackgroundTask(
            'startBgtask',
            ServiceData(
              t: BackgroundSerType.decryption,
              fileOps: _controller.currentFile.value!,
              isOld: _controller.isOld.value,
            ),
          );
          if (!res) return;
          // if (!AppLimitHandler.premiumAccess) {
          //   _purchase.usage.update((us) {
          //     us?.decryptions += 1;
          //   });
          // }
          _controller.resetAllvalue();
          showSnack(
            title: 'Task Backgrounded!',
            description: "We Will Notify you When the Decryption is Done",
            type: SnackType.success,
          );
          return;
        }
        final (res, error) = await _controller.currentFile.value!.decryptData(
          key,
          ServicesBinding.rootIsolateToken,
          isOld: _controller.isOld.value,
        );
        if (res == null) {
          showSnack(
            title: 'Oh! Decryption Failed',
            description: "Decryption Failed : $error",
            type: SnackType.warning,
          );
          return;
        }
        showSnack(
          title: 'Decryption Succeded!',
          description: "Whoa! You'r Data Is Now Decrypted",
          type: SnackType.success,
        );
        // if (!AppLimitHandler.premiumAccess) {
        //   _purchase.usage.update((us) {
        //     us?.decryptions += 1;
        //   });
        // }
        // _prov.showInterstitial(() {
        Get.to(() => Output(fileOps: res));
        // });
        _controller.resetAllvalue();
      } catch (e) {
        showSnack(
          title: 'Operation Failed!',
          description:
              ' Its More Likely The Encryption Key Or The File Does Not Math or Corrupted :Something Went Wrong With A Exception: $e Cotact Dream Technologies For support',
          type: SnackType.failure,
        );
        debugPrint('Something Went Wrong $e');
      }
    }, text: "Decrypting Data");
  }
}


/// TODO: only en/de can show rewarded ads 
/// changed how free works it will reset yearly instead of daily
/// added new analytics events for user interactions