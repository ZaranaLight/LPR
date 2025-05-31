import 'package:lpr_driver/lpr_driver.dart';

List<SettingsModel> settingsModelFromJson(String str) =>
    List<SettingsModel>.from(
      json.decode(str).map((x) => SettingsModel.fromJson(x)),
    );

String settingsModelToJson(List<SettingsModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SettingsModel {
  String? id;
  String? key;
  String? value;
  DateTime? createdAt;
  DateTime? updatedAt;

  SettingsModel({
    this.id,
    this.key,
    this.value,
    this.createdAt,
    this.updatedAt,
  });

  SettingsModel copyWith({
    String? id,
    String? key,
    String? value,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SettingsModel(
    id: id ?? this.id,
    key: key ?? this.key,
    value: value ?? this.value,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory SettingsModel.fromJson(Map<String, dynamic> json) => SettingsModel(
    id: json["id"],
    key: json["key"],
    value: json["value"],
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null
        ? null
        : DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "key": key,
    "value": value,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
  };
}
