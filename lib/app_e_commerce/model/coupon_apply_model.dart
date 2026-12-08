// To parse this JSON data, do
//
//     final couponApplyModel = couponApplyModelFromJson(jsonString);

import 'dart:convert';

CouponApplyModel couponApplyModelFromJson(String str) => CouponApplyModel.fromJson(json.decode(str));

String couponApplyModelToJson(CouponApplyModel data) => json.encode(data.toJson());

class CouponApplyModel {
  String? status;
  String? message;
  int? discountAmount;
  String? coupon;
  String? discountType;
  int? subtotal;
  int? newTotal;

  CouponApplyModel({
    this.status,
    this.message,
    this.discountAmount,
    this.coupon,
    this.discountType,
    this.subtotal,
    this.newTotal,
  });

  CouponApplyModel copyWith({
    String? status,
    String? message,
    int? discountAmount,
    String? coupon,
    String? discountType,
    int? subtotal,
    int? newTotal,
  }) =>
      CouponApplyModel(
        status: status ?? this.status,
        message: message ?? this.message,
        discountAmount: discountAmount ?? this.discountAmount,
        coupon: coupon ?? this.coupon,
        discountType: discountType ?? this.discountType,
        subtotal: subtotal ?? this.subtotal,
        newTotal: newTotal ?? this.newTotal,
      );

  factory CouponApplyModel.fromJson(Map<String, dynamic> json) => CouponApplyModel(
    status: json["status"],
    message: json["message"],
    discountAmount: json["discount_amount"],
    coupon: json["coupon"],
    discountType: json["discount_type"],
    subtotal: json["subtotal"],
    newTotal: json["new_total"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "discount_amount": discountAmount,
    "coupon": coupon,
    "discount_type": discountType,
    "subtotal": subtotal,
    "new_total": newTotal,
  };
}
