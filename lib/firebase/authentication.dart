// import 'package:encrypter/packagemng.dart';

// class Authentications {
//   static final Authentications _instance = Authentications._internal();
//   final _auth = FirebaseAuth.instance;
//   final _googleSign = GoogleSignIn.instance;

//   Authentications._internal() {
//     initialize();
//   }
//   factory Authentications() => _instance;

//   Future<void> initialize() async {
//     await _googleSign.initialize(
//       serverClientId:
//           "908349138034-7bme9s2m802lnqqcqqqapagma1ag9nc5.apps.googleusercontent.com",
//     );
//   }

//   bool isSigned() {
//     return _auth.currentUser != null;
//   }

//   Future<String?> getId() async {
//     return _auth.currentUser?.uid;
//   }

//   Future<FunctionResult> signInWithGoogle() async {
//     try {
//       final googleUser = await _googleSign.authenticate();
//       final googleAuth = googleUser.authentication;
//       final credential = GoogleAuthProvider.credential(
//         idToken: googleAuth.idToken,
//       );
//       UserCredential userCredential = await FirebaseAuth.instance
//           .signInWithCredential(credential);
//       if (userCredential.user != null) {
//         return FunctionResult(
//           status: UserStatus.signed,
//           data: UserData(
//             email: googleUser.email,
//             username: googleUser.displayName ?? "No Name",
//             imgUrl: googleUser.photoUrl,
//           ),
//         );
//       } else {
//         return const FunctionResult(
//           status: UserStatus.failed,
//           error: "Authentication failed",
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.message);
//     } catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }

//   Future<FunctionResult> reAuthenticate() async {
//     try {
//       final user = _auth.currentUser;
//       AuthCredential? credential;

//       final googleUser = await _googleSign.authenticate();
//       final googleAuth = googleUser.authentication;
//       credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

//       final userCredential = await user?.reauthenticateWithCredential(
//         credential,
//       );
//       if (userCredential?.user != null) {
//         return const FunctionResult(status: UserStatus.signed);
//       } else {
//         return const FunctionResult(
//           status: UserStatus.failed,
//           error: "Authentication failed",
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.message);
//     } catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }

//   Future<FunctionResult> signOut() async {
//     try {
//       await _auth.signOut();
//       await _googleSign.signOut();
//       final user = _auth.currentUser;
//       if (user == null) {
//         return const FunctionResult(status: UserStatus.signedout);
//       } else {
//         return const FunctionResult(
//           status: UserStatus.failed,
//           error: "Sign Out Failed",
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.message);
//     } catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }

//   Future<FunctionResult> deleteAccount() async {
//     try {
//       final user = _auth.currentUser;
//       if (user != null) {
//         await user.delete();
//         await _googleSign.signOut();
//         return FunctionResult(status: UserStatus.signedout);
//       } else {
//         return FunctionResult(status: UserStatus.failed, error: "No User");
//       }
//     } on FirebaseAuthException catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.message);
//     } catch (e) {
//       debugPrint("something Went Wrong $e");
//       return FunctionResult(status: UserStatus.failed, error: e.toString());
//     }
//   }
// }
