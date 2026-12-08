// To parse this JSON data, do
//
//     final getDeliveryChargeModel = getDeliveryChargeModelFromJson(jsonString);

import 'dart:convert';

GetDeliveryChargeModel getDeliveryChargeModelFromJson(String str) => GetDeliveryChargeModel.fromJson(json.decode(str));

String getDeliveryChargeModelToJson(GetDeliveryChargeModel data) => json.encode(data.toJson());

class GetDeliveryChargeModel {
  bool? status;
  String? message;
  Data? data;

  GetDeliveryChargeModel({
    this.status,
    this.message,
    this.data,
  });

  GetDeliveryChargeModel copyWith({
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetDeliveryChargeModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetDeliveryChargeModel.fromJson(Map<String, dynamic> json) => GetDeliveryChargeModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  int? id;
  String? amount;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  Data({
    this.id,
    this.amount,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Data copyWith({
    int? id,
    String? amount,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      Data(
        id: id ?? this.id,
        amount: amount ?? this.amount,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    amount: json["amount"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "amount": amount,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "deleted_at": deletedAt,
  };
}
