// To parse this JSON data, do
//
//     final loginRes = loginResFromJson(jsonString);

import 'dart:convert';

// To parse this JSON data, do
//
//     final loginRes = loginResFromJson(jsonString);

// LoginRes loginResFromJson(String str) => LoginRes.fromJson(json.decode(str));
//
// String loginResToJson(LoginRes data) => json.encode(data.toJson());
//
// class LoginRes {
//   SecurityInformation? securityInformation;
//   PersonalInformation? personalInformation;
//
//   LoginRes({this.securityInformation, this.personalInformation});
//
//   factory LoginRes.fromJson(Map<String, dynamic> json) => LoginRes(
//     securityInformation: SecurityInformation.fromJson(
//       json["securityInformation"],
//     ),
//     personalInformation: PersonalInformation.fromJson(
//       json["personalInformation"],
//     ),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "securityInformation": securityInformation?.toJson(),
//     "personalInformation": personalInformation?.toJson(),
//   };
// }
//
// class PersonalInformation {
//   String email;
//   dynamic phone;
//
//   PersonalInformation({required this.email, required this.phone});
//
//   factory PersonalInformation.fromJson(Map<String, dynamic> json) =>
//       PersonalInformation(email: json["email"], phone: json["phone"]);
//
//   Map<String, dynamic> toJson() => {"email": email, "phone": phone};
// }
//
// class SecurityInformation {
//   int? id;
//   String? username;
//   dynamic tfaEmailEnabled;
//   dynamic tfaPhoneEnabled;
//   bool? enabled;
//   bool? blocked;
//   String? fbUid;
//   String? fcmToken;
//   DateTime? userCreatedAt;
//   int? roleId;
//   String? roleName;
//   String? ability;
//   String? token;
//   String? tokenType;
//   double? expiresInSeconds;
//   String? refreshToken;
//   String? loginDateTime;
//
//   SecurityInformation({
//     this.id,
//     this.username,
//     this.tfaEmailEnabled,
//     this.tfaPhoneEnabled,
//     this.enabled,
//     this.blocked,
//     this.fbUid,
//     this.fcmToken,
//     this.userCreatedAt,
//     this.roleId,
//     this.roleName,
//     this.ability,
//     this.token,
//     this.tokenType,
//     this.expiresInSeconds,
//     this.refreshToken,
//     this.loginDateTime,
//   });
//
//   factory SecurityInformation.fromJson(Map<String, dynamic> json) =>
//       SecurityInformation(
//         id: json["id"],
//         username: json["username"],
//         tfaEmailEnabled: json["tfaEmailEnabled"],
//         tfaPhoneEnabled: json["tfaPhoneEnabled"],
//         enabled: json["enabled"],
//         blocked: json["blocked"],
//         fbUid: json["fbUid"],
//         fcmToken: json["fcmToken"],
//         userCreatedAt: DateTime.parse(json["userCreatedAt"]),
//         roleId: json["roleId"],
//         roleName: json["roleName"],
//         ability: json["ability"],
//         token: json["token"],
//         tokenType: json["tokenType"],
//         expiresInSeconds: json["expiresInSeconds"]?.toDouble(),
//         refreshToken: json["refreshToken"],
//         loginDateTime: json["loginDateTime"],
//       );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "username": username,
//     "tfaEmailEnabled": tfaEmailEnabled,
//     "tfaPhoneEnabled": tfaPhoneEnabled,
//     "enabled": enabled,
//     "blocked": blocked,
//     "fbUid": fbUid,
//     "fcmToken": fcmToken,
//     "userCreatedAt": userCreatedAt?.toIso8601String(),
//     "roleId": roleId,
//     "roleName": roleName,
//     "ability": ability,
//     "token": token,
//     "tokenType": tokenType,
//     "expiresInSeconds": expiresInSeconds,
//     "refreshToken": refreshToken,
//     "loginDateTime": loginDateTime,
//   };
// }

LoginRes loginResFromJson(String str) => LoginRes.fromJson(json.decode(str));

String loginResToJson(LoginRes data) => json.encode(data.toJson());

class LoginRes {
  String? token;
  String? tokenType;

  LoginRes({this.token, this.tokenType});

  factory LoginRes.fromJson(Map<String, dynamic> json) =>
      LoginRes(token: json["token"], tokenType: json["token_type"]);

  Map<String, dynamic> toJson() => {"token": token, "token_type": tokenType};
}
