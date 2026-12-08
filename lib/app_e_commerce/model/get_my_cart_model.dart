// To parse this JSON data, do
//
//     final getMyCartModel = getMyCartModelFromJson(jsonString);

import 'dart:convert';

GetMyCartModel getMyCartModelFromJson(String str) => GetMyCartModel.fromJson(json.decode(str));

String getMyCartModelToJson(GetMyCartModel data) => json.encode(data.toJson());

class GetMyCartModel {
  bool? status;
  String? message;
  List<CartItem>? data;
  String? total;
  String? deliveryCharge;

  GetMyCartModel({
    this.status,
    this.message,
    this.data,
    this.total,
    this.deliveryCharge,
  });

  GetMyCartModel copyWith({
    bool? status,
    String? message,
    List<CartItem>? data,
    String? total,
    String? deliveryCharge,
  }) =>
      GetMyCartModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
        total: total ?? this.total,
        deliveryCharge: total ?? this.deliveryCharge,
      );

  factory GetMyCartModel.fromJson(Map<String, dynamic> json) => GetMyCartModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<CartItem>.from(json["data"]!.map((x) => CartItem.fromJson(x))),
    total: json["total"],
    deliveryCharge: json["delivery_charge"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "total": total,
    "delivery_charge": deliveryCharge,
  };
}

class CartItem {
  int? productId;
  String? name;
  String? image;
  int? price;
  int? qty;
  int? subtotal;
  int? totalQty;

  CartItem({
    this.productId,
    this.name,
    this.image,
    this.price,
    this.qty,
    this.subtotal,
    this.totalQty,
  });

  CartItem copyWith({
    int? productId,
    String? name,
    String? image,
    int? price,
    int? qty,
    int? subtotal,
    int? totalQty
  }) =>
      CartItem(
        productId: productId ?? this.productId,
        name: name ?? this.name,
        image: image ?? this.image,
        price: price ?? this.price,
        qty: qty ?? this.qty,
        subtotal: subtotal ?? this.subtotal,
        totalQty: totalQty ?? this.totalQty,
      );

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    productId: json["product_id"],
    name: json["name"],
    image: json["image"],
    price: json["price"],
    qty: json["qty"],
    subtotal: json["subtotal"],
    totalQty: json["total_qty"],
  );

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "name": name,
    "image": image,
    "price": price,
    "qty": qty,
    "subtotal": subtotal,
    "total_qty": totalQty,
  };
}
