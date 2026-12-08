// To parse this JSON data, do
//
//     final cartUpdateModel = cartUpdateModelFromJson(jsonString);

import 'dart:convert';

CartUpdateModel cartUpdateModelFromJson(String str) => CartUpdateModel.fromJson(json.decode(str));

String cartUpdateModelToJson(CartUpdateModel data) => json.encode(data.toJson());

class CartUpdateModel {
  bool? status;
  String? message;
  List<Datum>? data;

  CartUpdateModel({
    this.status,
    this.message,
    this.data,
  });

  CartUpdateModel copyWith({
    bool? status,
    String? message,
    List<Datum>? data,
  }) =>
      CartUpdateModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory CartUpdateModel.fromJson(Map<String, dynamic> json) => CartUpdateModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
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
