// To parse this JSON data, do
//
//     final getPackagesModel = getPackagesModelFromJson(jsonString);

import 'dart:convert';

GetPackagesModel getPackagesModelFromJson(String str) => GetPackagesModel.fromJson(json.decode(str));

String getPackagesModelToJson(GetPackagesModel data) => json.encode(data.toJson());

class GetPackagesModel {
  bool? status;
  String? message;
  List<Packages>? data;

  GetPackagesModel({
    this.status,
    this.message,
    this.data,
  });

  GetPackagesModel copyWith({
    bool? status,
    String? message,
    List<Packages>? data,
  }) =>
      GetPackagesModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetPackagesModel.fromJson(Map<String, dynamic> json) => GetPackagesModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Packages>.from(json["data"]!.map((x) => Packages.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Packages {
  int? id;
  String? name;
  String? amount;
  String? type;
  String? priceKey;
  int? totalInsepction;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;
  List<Feature>? features;
  int? isStatus;

  Packages({
    this.id,
    this.name,
    this.amount,
    this.type,
    this.priceKey,
    this.totalInsepction,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.features,
    this.isStatus
  });

  Packages copyWith({
    int? id,
    String? name,
    String? amount,
    String? type,
    String? priceKey,
    int? totalInsepction,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
    List<Feature>? features,
    int? isStatus,
  }) =>
      Packages(
        id: id ?? this.id,
        name: name ?? this.name,
        amount: amount ?? this.amount,
        type: type ?? this.type,
        priceKey: priceKey ?? this.priceKey,
        totalInsepction: totalInsepction ?? this.totalInsepction,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        features: features ?? this.features,
        isStatus: isStatus ?? this.isStatus,
      );

  factory Packages.fromJson(Map<String, dynamic> json) => Packages(
    id: json["id"],
    name: json["name"],
    amount: json["amount"],
    type: json["type"],
    priceKey: json["price_key"],
    totalInsepction: json["total_insepction"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    isStatus: json["is_status"],
    features: json["features"] == null ? [] : List<Feature>.from(json["features"]!.map((x) => Feature.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "amount": amount,
    "type": type,
    "price_key": priceKey,
    "total_insepction": totalInsepction,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "deleted_at": deletedAt,
    "is_status": isStatus,
    "features": features == null ? [] : List<dynamic>.from(features!.map((x) => x.toJson())),
  };
}

class Feature {
  int? id;
  int? packageId;
  String? text;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  Feature({
    this.id,
    this.packageId,
    this.text,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Feature copyWith({
    int? id,
    int? packageId,
    String? text,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      Feature(
        id: id ?? this.id,
        packageId: packageId ?? this.packageId,
        text: text ?? this.text,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory Feature.fromJson(Map<String, dynamic> json) => Feature(
    id: json["id"],
    packageId: json["package_id"],
    text: json["text"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "package_id": packageId,
    "text": text,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "deleted_at": deletedAt,
  };
}
