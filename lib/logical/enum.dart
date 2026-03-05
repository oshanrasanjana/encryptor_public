import 'package:encrypter/packagemng.dart';

enum SnackType {
  warning(Colors.amber),
  success(Colors.lightGreen),
  failure(Colors.redAccent),
  info(Colors.blueAccent);

  final Color color;
  const SnackType(this.color);
}

enum UserStatus { signed, failed, signedout }

// enum AdIds {
//   appOpen(

//   ),
//   banner(
  //TODO your data
//   ),
//   interstitial(
   
//   ),
//   reward(
    
//   );

//   final String id;
//   final String testId;

//   const AdIds({required this.id, required this.testId});

//   String get getId => kDebugMode ? testId : id;
// }

// enum Packages {
//   forever(
   //YOUR DATA HERE
//   ),
//   monthly(
    
//   );

//   final SubscriptionData data;
//   const Packages(this.data);
// }

enum BackgroundSerType {
  encryption("Encrypted"),
  decryption("Decrypted");

  final String name;
  const BackgroundSerType(this.name);
}
