import 'package:encrypter/packagemng.dart';

// class FunctionResult {
//   final UserStatus status;
//   final String? error;
//   final UserData? data;
//   final Profile? profile;
//   final Object? res;
//   const FunctionResult({
//     required this.status,
//     this.error,
//     this.data,
//     this.profile,
//     this.res,
//   });
// }

// class UserData {
//   String? email;
//   String? username;
//   String? password;
//   String? imgUrl;
//   UserData({this.email, this.password, this.username, this.imgUrl});
// }

// class Profile {
//   String? email;
//   String? username;
//   String? imgUrl;
//   bool isPremium;
//   bool isSubscribe;
//   final DateTime createdTime;
//   String? birthday;

//   Profile({
//     this.email,
//     this.username,
//     this.imgUrl,
//     this.isPremium = false,
//     required this.createdTime,
//     this.isSubscribe = false,
//     this.birthday,
//   });

//   /// Factory from JSON
//   factory Profile.fromJson(Map<String, dynamic> data) {
//     return Profile(
//       createdTime: DateTime.parse(data["createdTime"]),
//       email: data["email"],
//       username: data["username"],
//       imgUrl: data["imgUrl"],
//       isPremium: data["isPremium"] ?? false,
//       isSubscribe: data["isSubscribe"] ?? false,
//       birthday: data["birthday"],
//     );
//   }

//   /// Convert to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       "email": email,
//       "username": username,
//       "imgUrl": imgUrl,
//       "isPremium": isPremium,
//       "isSubscribe": isSubscribe,
//       "createdTime": createdTime.toIso8601String(),
//       "birthday": birthday,
//     };
//   }

//   /// Calculate age in years from birthday string
//   int get age {
//     try {
//       if (birthday == null) return 17;
//       final birthDate = DateTime.parse(birthday!);
//       final now = DateTime.now();
//       int years = now.year - birthDate.year;
//       if (now.month < birthDate.month ||
//           (now.month == birthDate.month && now.day < birthDate.day)) {
//         years--;
//       }
//       return years;
//     } catch (_) {
//       return 17;
//     }
//   }

//   /// Get ad rating based on age
//   String get adAge => age >= 18 ? MaxAdContentRating.ma : MaxAdContentRating.t;
// }

// class SubscriptionData {
//   final String label;
//   final String tag;
//   final String price;
//   final String description;
//   final bool isSubscribe;

//   final String id;

//   const SubscriptionData({
//     required this.id,
//     required this.label,
//     required this.tag,
//     required this.price,
//     required this.description,
//     required this.isSubscribe,
//   });
// }

// class LimitHandler {
//   int encryptions;
//   int decryptions;
//   LimitHandler({this.decryptions = 0, this.encryptions = 0});

//   LimitHandler updateWith({int? encryptions, int? decryptions}) {
//     return LimitHandler(
//       decryptions: decryptions ?? this.decryptions,
//       encryptions: encryptions ?? this.encryptions,
//     );
//   }

//   factory LimitHandler.withString(String d) {
//     final dec = json.decode(d);
//     return LimitHandler(
//       decryptions: dec["decryptions"],
//       encryptions: dec["encryptions"],
//     );
//   }

//   String toJsonString() {
//     return json.encode({
//       "decryptions": decryptions,
//       "encryptions": encryptions,
//     });
//   }

//   bool get isNoEncrypt => encryptions >= 5;
//   bool get isNoDecrypt => decryptions >= 3;
// }

class ServiceData {
  final BackgroundSerType t;
  final FileOperations fileOps;

  final bool isOld;

  ServiceData({this.isOld = false, required this.t, required this.fileOps});

  factory ServiceData.fromJson(Map<String, dynamic> d) {
    return ServiceData(
      t:
          BackgroundSerType.values.firstWhereOrNull((v) => v.name == d["t"]) ??
          BackgroundSerType.encryption,
      fileOps: FileOperations.fromJsonS(d["fileOps"]),
      isOld: d["isOld"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {"t": t.name, "fileOps": fileOps.toString(), "isOld": isOld};
  }
}
