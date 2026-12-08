// To parse this JSON data, do
//
//     final getSubscriptionListModel = getSubscriptionListModelFromJson(jsonString);

import 'dart:convert';

GetSubscriptionListModel getSubscriptionListModelFromJson(String str) => GetSubscriptionListModel.fromJson(json.decode(str));

String getSubscriptionListModelToJson(GetSubscriptionListModel data) => json.encode(data.toJson());

class GetSubscriptionListModel {
  bool? status;
  String? message;
  List<SubscriptionData>? data;

  GetSubscriptionListModel({
    this.status,
    this.message,
    this.data,
  });

  GetSubscriptionListModel copyWith({
    bool? status,
    String? message,
    List<SubscriptionData>? data,
  }) =>
      GetSubscriptionListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetSubscriptionListModel.fromJson(Map<String, dynamic> json) => GetSubscriptionListModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<SubscriptionData>.from(json["data"]!.map((x) => SubscriptionData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class SubscriptionData {
  int? id;
  int? userId;
  String? stripeCheckoutSessionId;
  String? stripeSubscriptionId;
  int? planId;
  String? planPriceId;
  int? price;
  DateTime? planStartDate;
  DateTime? planEndDate;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  Package? package;

  SubscriptionData({
    this.id,
    this.userId,
    this.stripeCheckoutSessionId,
    this.stripeSubscriptionId,
    this.planId,
    this.planPriceId,
    this.price,
    this.planStartDate,
    this.planEndDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.package,
  });

  SubscriptionData copyWith({
    int? id,
    int? userId,
    String? stripeCheckoutSessionId,
    String? stripeSubscriptionId,
    int? planId,
    String? planPriceId,
    int? price,
    DateTime? planStartDate,
    DateTime? planEndDate,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    Package? package,
  }) =>
      SubscriptionData(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        stripeCheckoutSessionId: stripeCheckoutSessionId ?? this.stripeCheckoutSessionId,
        stripeSubscriptionId: stripeSubscriptionId ?? this.stripeSubscriptionId,
        planId: planId ?? this.planId,
        planPriceId: planPriceId ?? this.planPriceId,
        price: price ?? this.price,
        planStartDate: planStartDate ?? this.planStartDate,
        planEndDate: planEndDate ?? this.planEndDate,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        package: package ?? this.package,
      );

  factory SubscriptionData.fromJson(Map<String, dynamic> json) => SubscriptionData(
    id: json["id"],
    userId: json["user_id"],
    stripeCheckoutSessionId: json["stripe_checkout_session_id"],
    stripeSubscriptionId: json["stripe_subscription_id"],
    planId: json["plan_id"],
    planPriceId: json["plan_price_id"],
    price: json["price"],
    planStartDate: json["plan_start_date"] == null ? null : DateTime.parse(json["plan_start_date"]),
    planEndDate: json["plan_end_date"] == null ? null : DateTime.parse(json["plan_end_date"]),
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    package: json["package"] == null ? null : Package.fromJson(json["package"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "stripe_checkout_session_id": stripeCheckoutSessionId,
    "stripe_subscription_id": stripeSubscriptionId,
    "plan_id": planId,
    "plan_price_id": planPriceId,
    "price": price,
    "plan_start_date": planStartDate?.toIso8601String(),
    "plan_end_date": planEndDate?.toIso8601String(),
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "package": package?.toJson(),
  };
}

class Package {
  int? id;
  String? name;
  String? amount;
  String? type;
  String? priceKey;
  int? totalInsepction;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  Package({
    this.id,
    this.name,
    this.amount,
    this.type,
    this.priceKey,
    this.totalInsepction,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Package copyWith({
    int? id,
    String? name,
    String? amount,
    String? type,
    String? priceKey,
    int? totalInsepction,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      Package(
        id: id ?? this.id,
        name: name ?? this.name,
        amount: amount ?? this.amount,
        type: type ?? this.type,
        priceKey: priceKey ?? this.priceKey,
        totalInsepction: totalInsepction ?? this.totalInsepction,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory Package.fromJson(Map<String, dynamic> json) => Package(
    id: json["id"],
    name: json["name"],
    amount: json["amount"],
    type: json["type"],
    priceKey: json["price_key"],
    totalInsepction: json["total_insepction"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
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
  };
}
