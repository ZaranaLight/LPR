// To parse this JSON data, do
//
//     final loginRes = loginResFromJson(jsonString);

import 'dart:convert';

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
