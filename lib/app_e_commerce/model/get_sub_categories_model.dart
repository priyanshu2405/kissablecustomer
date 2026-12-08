// To parse this JSON data, do
//
//     final getSubCategoriesModel = getSubCategoriesModelFromJson(jsonString);

import 'dart:convert';

GetSubCategoriesModel getSubCategoriesModelFromJson(String str) => GetSubCategoriesModel.fromJson(json.decode(str));

String getSubCategoriesModelToJson(GetSubCategoriesModel data) => json.encode(data.toJson());

class GetSubCategoriesModel {
  bool? status;
  String? message;
  List<Datum>? data;
  int? count;

  GetSubCategoriesModel({
    this.status,
    this.message,
    this.data,
    this.count,
  });

  GetSubCategoriesModel copyWith({
    bool? status,
    String? message,
    List<Datum>? data,
    int? count,
  }) =>
      GetSubCategoriesModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
        count: count ?? this.count,
      );

  factory GetSubCategoriesModel.fromJson(Map<String, dynamic> json) => GetSubCategoriesModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "count": count,
  };
}

class Datum {
  int? id;
  int? categoryId;
  String? subcategory;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  Datum({
    this.id,
    this.categoryId,
    this.subcategory,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Datum copyWith({
    int? id,
    int? categoryId,
    String? subcategory,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      Datum(
        id: id ?? this.id,
        categoryId: categoryId ?? this.categoryId,
        subcategory: subcategory ?? this.subcategory,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    categoryId: json["category_id"],
    subcategory: json["subcategory"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "category_id": categoryId,
    "subcategory": subcategory,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "deleted_at": deletedAt,
  };
}
