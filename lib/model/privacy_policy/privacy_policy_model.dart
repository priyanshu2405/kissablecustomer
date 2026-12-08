// To parse this JSON data, do
//
//     final getPrivacyPolicyModel = getPrivacyPolicyModelFromJson(jsonString);

import 'dart:convert';

GetPrivacyPolicyModel getPrivacyPolicyModelFromJson(String str) => GetPrivacyPolicyModel.fromJson(json.decode(str));

String getPrivacyPolicyModelToJson(GetPrivacyPolicyModel data) => json.encode(data.toJson());

class GetPrivacyPolicyModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetPrivacyPolicyModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetPrivacyPolicyModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetPrivacyPolicyModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetPrivacyPolicyModel.fromJson(Map<String, dynamic> json) => GetPrivacyPolicyModel(
    statusCode: json["status_code"],
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  int? id;
  String? description;

  Data({
    this.id,
    this.description,
  });

  Data copyWith({
    int? id,
    String? description,
  }) =>
      Data(
        id: id ?? this.id,
        description: description ?? this.description,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "description": description,
  };
}
