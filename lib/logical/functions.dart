// ignore_for_file: use_build_context_synchronously
import 'dart:io';
import 'package:encrypter/packagemng.dart';
import 'package:path/path.dart' as pa;

// void startRating(int rate) {
//   if (rate >= 3) {
//     StoreRedirect.redirect(androidAppId: "com.DreamTech.Encrypter");
//   } else {
//     // manageFeedback(context);
//     showSnack(
//       title: 'What Seems To Be The Problem!',
//       description:
//           'Please Send Us a Private Feedback So We Can Improve Our App',
//       type: SnackType.warning,
//     );
//   }
// }

//
//functions for uploading off tread
//
Future<FileOperations?> uploadFile() async {
  try {
    final res = await _checkPermission(Permission.storage, "File Access");
    if (!res) return null;
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any,
    );
    String? path = result?.files.single.path;
    if (path != null) {
      final data = FileOperations(
        filePath: path,
        end: pa.extension(path),
        name: pa.basename(path),
      );
      // final en = data.end!;
      // final res = AppLimitHandler.fileTypeSupport(en);
      // if (res) return data;
      // final stat = await showLimitDialog(
      //   "Fie Type Not Supported",
      //   "We Do Not Support '$en' Files In Free Version",
      //   "Cancelling Uploading '$en' file",
      //   "❌",
      // );
      // if (stat)
       return data;
    }
    return null;
  } catch (e) {
    debugPrint('Error $e');
    showSnack(
      title: 'Oh!',
      description:
          'Uploading Failed With Exception :$e : If you need Help Please Contact Dream Technologies',
      type: SnackType.failure,
    );
    return null;
  }
}

//temparary not using
void copyData(String data, BuildContext context) {
  try {
    Clipboard.setData(ClipboardData(text: data));
  } catch (e) {
    showSnack(
      title: 'Oh!',
      description:
          'Copying To Clipboard Failed with a Exception $e :If You Need Help Please Contact Dream Technologies',
      type: SnackType.failure,
    );
    debugPrint("Error Occured : $e");
  }
}

void downloadFile(Uint8List data, String name) async {
  try {
    String? path = await FilePicker.platform.saveFile(
      fileName: name,
      bytes: data,
    );
    if (path == null) {
      showSnack(
        title: 'Warning!',
        description:
            'You have Cancelled the Process : Try again after Allowing Required Permission',
        type: SnackType.warning,
      );
    } else {
      showSnack(
        title: 'Success!',
        description: 'File Downloaded Successfully',
        type: SnackType.success,
      );
    }
  } catch (e) {
    showSnack(
      title: 'Oh!',
      description:
          'Something Went Wrong : $e : If You Need Help Please Contact Dream Technologies',
      type: SnackType.failure,
    );
    debugPrint("Error Occured While Completing the Operation $e");
  }
}

void showSnack({
  required String title,
  required String description,
  required SnackType type,
}) {
  Get.snackbar(
    title,
    description,
    snackPosition: SnackPosition.TOP,
    backgroundColor: Get.theme.colorScheme.surface.withAlpha(220),
    colorText: type.color,
  );
}

double fontSize(String prase) {
  if (prase.length > 100) {
    return 9;
  }
  if (prase.length > 70) {
    return 11;
  }
  if (prase.length > 50) {
    return 13;
  } else if (prase.length > 40) {
    return 16;
  } else if (prase.length > 25) {
    return 20;
  } else {
    return 25;
  }
}

void shareFile(String path, String name) async {
  try {
    final result = await SharePlus.instance.share(
      ShareParams(
        subject: "Share File",
        text:
            "This File Was Encrypted With The Encryptor App - Click Here to try for Yourself.[ https://play.google.com/store/apps/details?id=com.DreamTech.Encrypter]",
        files: [XFile(path, name: name)],
      ),
    );
    if (result.status == ShareResultStatus.success) {
      showSnack(
        title: 'Whoa!',
        description: 'File Sharing Succeded',
        type: SnackType.success,
      );
    } else {
      showSnack(
        title: 'Oh!',
        description:
            'File Sharing Failed/ You may have Cancelled the Operation ',
        type: SnackType.warning,
      );
    }
  } catch (e) {
    showSnack(
      title: 'Sharing File Failed',
      description:
          'Something Went Wrong : $e : If You Need Help Please Contact Dream Technologies',
      type: SnackType.failure,
    );
  }
}

// void manageFeedback(BuildContext context) {
//   const back = Color.fromARGB(255, 197, 197, 250);
//   final size = MediaQuery.of(context).size;
//   String feedback = "";
//   showDialog(
//
//     barrierDismissible: true,
//     builder: (BuildContext cont) => Dialog(
//       backgroundColor: back,
//       child: SizedBox(
//         height: size.height * 0.5,
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Hi There!",
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.w800,
//                       fontSize: 30,
//                     ),
//                   ),
//                   const SizedBox(width: 5),
//                   Image.asset(
//                     "assets/2 image.png",
//                     width: 35,
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 5),
//               const Text(
//                 "How's it Going ?",
//                 style: TextStyle(
//                   color: Color.fromARGB(255, 33, 32, 32),
//                   fontWeight: FontWeight.w600,
//                   fontSize: 30,
//                 ),
//               ),
//               const SizedBox(height: 5),
//               Container(
//                 height: size.height * 0.2,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   color: Colors.black.withValues(alpha: 0.5),
//                   boxShadow: const [
//                     BoxShadow(
//                       color: Color.fromARGB(255, 4, 83, 123),
//                       blurRadius: 1,
//                       offset: Offset(0, 1),
//                     ),
//                     BoxShadow(
//                       color: Color.fromARGB(190, 4, 83, 123),
//                       blurRadius: 2,
//                       offset: Offset(0, 3),
//                     ),
//                     BoxShadow(),
//                   ],
//                 ),
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Row(
//                   children: [
//                     const Icon(
//                       Icons.feedback_rounded,
//                       color: Color.fromARGB(255, 255, 254, 254),
//                       size: 30,
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: TextField(
//                         style: const TextStyle(
//                           color: Colors.white,
//                         ),
//                         onChanged: (val) {
//                           feedback = val;
//                         },
//                         maxLines: null,
//                         expands: true,
//                         decoration: const InputDecoration(
//                           hintText: "Feedback",
//                           hintStyle: TextStyle(
//                             color: Colors.grey,
//                             fontWeight: FontWeight.w600,
//                             fontSize: 20,
//                           ),
//                           border: InputBorder.none,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 5),
//               const Text(
//                 "*** Feel Free To Share Your Experience ,Thoughts ,Suggestions On Our App! Which Help Us To Improve Your Experience",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.w500,
//                   fontSize: 16,
//                 ),
//               ),
//               Expanded(
//                 child: SizedBox(
//                   child: Center(
//                     child: LowRoundedButton(
//                       label: "Submit",
//                       icon: Icons.drive_file_rename_outline_sharp,
//                       maxsize: const Size(200, 80),
//                       onPressed: () {
//                         FireStore().storeFeedBack(
//                             feedback: feedback,  );
//                         Navigator.pop(context);
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }

class MyDebouncer {
  MyDebouncer({required this.delay});
  late Duration delay;

  Timer? _timer;

  void call(Future<void> Function() action) {
    if (_timer != null && _timer!.isActive) {
      _timer!.cancel();
    }

    _timer = Timer(delay, () async {
      await action();
    });
  }
}

void functionMaker(
  FutureOr<VoidCallback>? callback, [
  String? overlayText,
  Widget? overlayWidget,
  bool noOverlay = false,
]) {
  if (callback is Future Function()) {
    if (noOverlay) {
      callback();
      return;
    }
    showOverlay(callback, text: overlayText, child: overlayWidget);
  } else if (callback is VoidCallback) {
    callback();
  }
}

Future<String?> selectAPicture(String name) async {
  try {
    final res = await _checkPermission(Permission.mediaLibrary, "Photos");
    if (!res) return null;
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    return pickedFile?.path;
  } catch (e) {
    debugPrint("Something Went Wrong $e");
    return null;
  }
}

Future<bool> _checkPermission(
  Permission permission,
  String permissionName,
) async {
  if (Platform.isAndroid) {
    int sdkInt = await getAndroidApiLevel();
    if (permission == Permission.storage) {
      if (sdkInt > 32) {
        return true;
      }
    }
    if (sdkInt < 33) {
      final isPerm =
          permission == Permission.audio ||
          permission == Permission.mediaLibrary;
      if (isPerm) {
        permission = Permission.storage;
        permissionName = "Storage";
      }
    }
  }

  final status = await permission.request();
  if (status.isGranted) return true;

  // If denied or permanently denied, show dialog
  if (status.isDenied || status.isPermanentlyDenied) {
    bool? retry = await UserInt.showAppDialog(
      "$permissionName Permission Required",
      type: SnackType.warning,
      body: "Please grant $permissionName permission to proceed.",
      okButton: "Retry",
      cancelButton: "Open Settings",
    );

    if (retry == true) {
      return await _checkPermission(permission, permissionName);
    } else {
      await openAppSettings();
    }
  }

  return false;
}

Future<int> getAndroidApiLevel() async {
  if (!Platform.isAndroid) return 0;
  final deviceInfo = DeviceInfoPlugin();
  final androidInfo = await deviceInfo.androidInfo;
  return androidInfo.version.sdkInt;
}
