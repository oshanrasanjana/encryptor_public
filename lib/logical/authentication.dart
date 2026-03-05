// import 'package:flutter/material.dart';
// import 'package:local_auth/local_auth.dart';

// Future<bool?> checkLock(bool islocked) async {
//   final LocalAuthentication localAuthentication = LocalAuthentication();
//   bool authenticated = false;
//   try {
//     authenticated = await localAuthentication.authenticate(
//       localizedReason:
//           islocked ? 'Authenticate to Deactivate' : 'Authenticate to Activate',
//     );
//     return authenticated;
//   } catch (e) {
//     //TODO:add a toast
//     debugPrint("Error Occured While Operation :$e");
//   }
//   return null;
// }

// Future<bool?> verifyAuth() async {
//   final LocalAuthentication localAuthentication = LocalAuthentication();
//   try {
//     return await localAuthentication.authenticate(
//       localizedReason: 'Verify Your Identity',
//       options: const AuthenticationOptions(
//         stickyAuth: true,
//       ),
//     );
//   } catch (e) {
//     //TODO:add a toast
//     debugPrint("Error Occured While Operation :$e");
//   }
//   return null;
// }
