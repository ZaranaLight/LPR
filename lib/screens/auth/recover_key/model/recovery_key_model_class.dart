import 'dart:convert';

RecoveryRes recoveryResFromJson(String str) =>
    RecoveryRes.fromJson(json.decode(str));

String recoveryResToJson(RecoveryRes data) => json.encode(data.toJson());

class RecoveryRes {
  RecoveryRes();

  factory RecoveryRes.fromJson(Map<String, dynamic> json) => RecoveryRes();

  Map<String, dynamic> toJson() => {};
}
