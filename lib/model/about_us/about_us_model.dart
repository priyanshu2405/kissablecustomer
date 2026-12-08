// To parse this JSON data, do
//
//     final getAboutUsModel = getAboutUsModelFromJson(jsonString);

import 'dart:convert';

GetAboutUsModel getAboutUsModelFromJson(String str) => GetAboutUsModel.fromJson(json.decode(str));

String getAboutUsModelToJson(GetAboutUsModel data) => json.encode(data.toJson());

class GetAboutUsModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetAboutUsModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetAboutUsModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetAboutUsModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetAboutUsModel.fromJson(Map<String, dynamic> json) => GetAboutUsModel(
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
