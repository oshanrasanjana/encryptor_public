// import 'package:encrypter/packagemng.dart';

// class FirestoreDb {
//   static final _firestore = FirebaseFirestore.instance;
//   static Future<FunctionResult> signIn([UserData? d]) async {
//     try {
//       final uId = await Authentications().getId();
//       if (uId == null) {
//         return FunctionResult(
//           status: UserStatus.failed,
//           error: "User Not Signed",
//         );
//       }
//       final doc = _firestore.doc("users/$uId");
//       final prof = await doc.get();
//       if (prof.exists) {
//         return FunctionResult(
//           status: UserStatus.signed,
//           profile: Profile.fromJson(prof.data() ?? {}),
//         );
//       }
//       final nprof = Profile(
//         createdTime: DateTime.now(),
//         email: d?.email,
//         username: d?.username,
//         imgUrl: d?.imgUrl,
//       );
//       await doc.set(nprof.toJson());
//       return FunctionResult(status: UserStatus.signed);
//     } catch (e) {
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }

//   static Future<FunctionResult> getProfile() async {
//     try {
//       final uId = await Authentications().getId();
//       if (uId == null) {
//         return FunctionResult(
//           status: UserStatus.failed,
//           error: "User Not Signed",
//         );
//       }
//       final doc = _firestore.doc("users/$uId");
//       final prof = await doc.get();
//       if (prof.exists) {
//         return FunctionResult(
//           status: UserStatus.signed,
//           profile: Profile.fromJson(prof.data() ?? {}),
//         );
//       }

//       return FunctionResult(
//         status: UserStatus.failed,
//         error: "No Profile Found",
//       );
//     } catch (e) {
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }

//   static Future<FunctionResult> setProfile(Profile profile) async {
//     try {
//       final uId = await Authentications().getId();
//       if (uId == null) {
//         return FunctionResult(
//           status: UserStatus.failed,
//           error: "User Not Signed",
//         );
//       }
//       final doc = _firestore.doc("users/$uId");
//       await doc.set(profile.toJson());
//       return FunctionResult(status: UserStatus.signed);
//     } catch (e) {
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }

//   static Future<FunctionResult> getReceipt() async {
//     try {
//       final uId = await Authentications().getId();
//       if (uId == null) {
//         return FunctionResult(
//           status: UserStatus.failed,
//           error: "User Not Signed",
//         );
//       }
//       final doc = _firestore.doc("receipts/$uId");
//       final prof = await doc.get();
//       if (prof.exists) {
//         return FunctionResult(status: UserStatus.signed, res: prof["purchase"]);
//       }

//       return FunctionResult(
//         status: UserStatus.failed,
//         error: "No Profile Found",
//       );
//     } catch (e) {
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }

//   static Future<FunctionResult> setReceipt(String? receipt) async {
//     try {
//       final uId = await Authentications().getId();
//       if (uId == null) {
//         return FunctionResult(
//           status: UserStatus.failed,
//           error: "User Not Signed",
//         );
//       }
//       final doc = _firestore.doc("receipts/$uId");
//       await doc.set({"purchase": receipt});
//       return FunctionResult(status: UserStatus.signed);
//     } catch (e) {
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }
// }
