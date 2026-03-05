// import 'dart:io';
// import 'package:encrypter/packagemng.dart';
// import 'package:path/path.dart' as pa;

// class FirebaseStr {
//   static final fs = FirebaseStorage.instance;

//   static Future<String?> uploadProofPic(String path) async {
//     try {
//       final uID = await Authentications().getId();
//       if (uID == null) {
//         return null;
//       }
//       final file = File(path);
//       final uP = fs.ref().child("proofs/$uID/${pa.basename(file.path)}");
//       final ut = uP.putFile(file);
//       await ut.timeout(Duration(seconds: 30));
//       return await ut.then((s) {
//         return s.ref.fullPath;
//       });
//     } catch (e) {
//       debugPrint("Something Went Wrong $e");
//       return null;
//     }
//   }
// }
