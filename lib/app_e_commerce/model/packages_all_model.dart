// To parse this JSON data, do
//
//     final getPackagesAllModel = getPackagesAllModelFromJson(jsonString);

import 'dart:convert';

GetPackagesAllModel getPackagesAllModelFromJson(String str) => GetPackagesAllModel.fromJson(json.decode(str));

String getPackagesAllModelToJson(GetPackagesAllModel data) => json.encode(data.toJson());

class GetPackagesAllModel {
  bool? status;
  String? message;
  List<PackageType>? data;

  GetPackagesAllModel({
    this.status,
    this.message,
    this.data,
  });

  GetPackagesAllModel copyWith({
    bool? status,
    String? message,
    List<PackageType>? data,
  }) =>
      GetPackagesAllModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetPackagesAllModel.fromJson(Map<String, dynamic> json) => GetPackagesAllModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<PackageType>.from(json["data"]!.map((x) => PackageType.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class PackageType {
  int? id;
  String? type;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  PackageType({
    this.id,
    this.type,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  PackageType copyWith({
    int? id,
    String? type,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      PackageType(
        id: id ?? this.id,
        type: type ?? this.type,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory PackageType.fromJson(Map<String, dynamic> json) => PackageType(
    id: json["id"],
    type: json["type"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "deleted_at": deletedAt,
  };
}
