// To parse this JSON data, do
//
//     final addToCartModel = addToCartModelFromJson(jsonString);

import 'dart:convert';

AddToCartModel addToCartModelFromJson(String str) => AddToCartModel.fromJson(json.decode(str));

String addToCartModelToJson(AddToCartModel data) => json.encode(data.toJson());

class AddToCartModel {
  bool? status;
  String? message;
  List<Datum>? data;

  AddToCartModel({
    this.status,
    this.message,
    this.data,
  });

  AddToCartModel copyWith({
    bool? status,
    String? message,
    List<Datum>? data,
  }) =>
      AddToCartModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory AddToCartModel.fromJson(Map<String, dynamic> json) {
    return AddToCartModel(
      status: json["status"],
      message: json["message"],
      data: json["data"] == null
          ? []
          : json["data"] is List
          ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x)))
          : [Datum.fromJson(json["data"])], // ✅ handle single object
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : data!.map((x) => x.toJson()).toList(),
  };
}

class Datum {
  int? id;
  int? userId;
  int? productId;
  String? name;
  String? price;
  int? qty;
  String? image;
  DateTime? createdAt;
  DateTime? updatedAt;

  Datum({
    this.id,
    this.userId,
    this.productId,
    this.name,
    this.price,
    this.qty,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  Datum copyWith({
    int? id,
    int? userId,
    int? productId,
    String? name,
    String? price,
    int? qty,
    String? image,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Datum(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        productId: productId ?? this.productId,
        name: name ?? this.name,
        price: price ?? this.price,
        qty: qty ?? this.qty,
        image: image ?? this.image,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    userId: json["user_id"],
    productId: json["product_id"],
    name: json["name"],
    price: json["price"],
    qty: json["qty"],
    image: json["image"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "product_id": productId,
    "name": name,
    "price": price,
    "qty": qty,
    "image": image,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}