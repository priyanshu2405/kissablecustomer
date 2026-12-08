// To parse this JSON data, do
//
//     final getMyOrdersModel = getMyOrdersModelFromJson(jsonString);

import 'dart:convert';

GetMyOrdersModel getMyOrdersModelFromJson(String str) => GetMyOrdersModel.fromJson(json.decode(str));

String getMyOrdersModelToJson(GetMyOrdersModel data) => json.encode(data.toJson());

class GetMyOrdersModel {
  bool? status;
  String? message;
  List<Datum>? data;

  GetMyOrdersModel({
    this.status,
    this.message,
    this.data,
  });

  GetMyOrdersModel copyWith({
    bool? status,
    String? message,
    List<Datum>? data,
  }) =>
      GetMyOrdersModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetMyOrdersModel.fromJson(Map<String, dynamic> json) => GetMyOrdersModel(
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
  String? orderId;
  String? status;
  int? subTotal;
  int? discount;
  int? totalAmount;
  DateTime? placedOn;
  List<Product>? products;

  Datum({
    this.id,
    this.orderId,
    this.status,
    this.subTotal,
    this.discount,
    this.totalAmount,
    this.placedOn,
    this.products,
  });

  Datum copyWith({
    int? id,
    String? orderId,
    String? status,
    int? subTotal,
    int? discount,
    int? totalAmount,
    DateTime? placedOn,
    List<Product>? products,
  }) =>
      Datum(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        status: status ?? this.status,
        subTotal: subTotal ?? this.subTotal,
        discount: discount ?? this.discount,
        totalAmount: totalAmount ?? this.totalAmount,
        placedOn: placedOn ?? this.placedOn,
        products: products ?? this.products,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    orderId: json["order_id"],
    status: json["status"],
    subTotal: json["sub_total"],
    discount: json["discount"],
    totalAmount: json["total_amount"],
    placedOn: json["placed_on"] == null ? null : DateTime.parse(json["placed_on"]),
    products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "status": status,
    "sub_total": subTotal,
    "discount": discount,
    "total_amount": totalAmount,
    "placed_on": placedOn?.toIso8601String(),
    "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
  };
}

class Product {
  String? name;

  Product({
    this.name,
  });

  Product copyWith({
    String? name,
  }) =>
      Product(
        name: name ?? this.name,
      );

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
  };
}
