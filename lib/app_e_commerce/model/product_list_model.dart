// To parse this JSON data, do
//
//     final getProductListModel = getProductListModelFromJson(jsonString);

import 'dart:convert';

GetProductListModel getProductListModelFromJson(String str) => GetProductListModel.fromJson(json.decode(str));

String getProductListModelToJson(GetProductListModel data) => json.encode(data.toJson());

class GetProductListModel {
  bool? status;
  String? message;
  List<Product>? data;
  int? count;
  int? total;
  dynamic nextOffset;

  GetProductListModel({
    this.status,
    this.message,
    this.data,
    this.count,
    this.total,
    this.nextOffset,
  });

  GetProductListModel copyWith({
    bool? status,
    String? message,
    List<Product>? data,
    int? count,
    int? total,
    dynamic nextOffset,
  }) =>
      GetProductListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
        count: count ?? this.count,
        total: total ?? this.total,
        nextOffset: nextOffset ?? this.nextOffset,
      );

  factory GetProductListModel.fromJson(Map<String, dynamic> json) => GetProductListModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Product>.from(json["data"]!.map((x) => Product.fromJson(x))),
    count: json["count"],
    total: json["total"],
    nextOffset: json["next_offset"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "count": count,
    "total": total,
    "next_offset": nextOffset,
  };
}

class Product {
  int? id;
  int? brandId;
  String? name;
  String? image;
  int? categoryId;
  int? subcategoryId;
  String? price;
  dynamic oferPrice;
  int? totalQty;
  String? description;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  Product({
    this.id,
    this.brandId,
    this.name,
    this.image,
    this.categoryId,
    this.subcategoryId,
    this.price,
    this.oferPrice,
    this.totalQty,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Product copyWith({
    int? id,
    int? brandId,
    String? name,
    String? image,
    int? categoryId,
    int? subcategoryId,
    String? price,
    dynamic oferPrice,
    int? totalQty,
    String? description,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      Product(
        id: id ?? this.id,
        brandId: brandId ?? this.brandId,
        name: name ?? this.name,
        image: image ?? this.image,
        categoryId: categoryId ?? this.categoryId,
        subcategoryId: subcategoryId ?? this.subcategoryId,
        price: price ?? this.price,
        oferPrice: oferPrice ?? this.oferPrice,
        totalQty: totalQty ?? this.totalQty,
        description: description ?? this.description,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    brandId: json["brand_id"],
    name: json["name"],
    image: json["image"],
    categoryId: json["category_id"],
    subcategoryId: json["subcategory_id"],
    price: json["price"],
    oferPrice: json["ofer_price"],
    totalQty: json["total_qty"],
    description: json["description"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "brand_id": brandId,
    "name": name,
    "image": image,
    "category_id": categoryId,
    "subcategory_id": subcategoryId,
    "price": price,
    "ofer_price": oferPrice,
    "total_qty": totalQty,
    "description": description,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "deleted_at": deletedAt,
  };
}
