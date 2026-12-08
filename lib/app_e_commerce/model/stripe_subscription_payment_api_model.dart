// To parse this JSON data, do
//
//     final stripeSubscriptionPaymentApiModel = stripeSubscriptionPaymentApiModelFromJson(jsonString);

import 'dart:convert';

StripeSubscriptionPaymentApiModel stripeSubscriptionPaymentApiModelFromJson(String str) => StripeSubscriptionPaymentApiModel.fromJson(json.decode(str));

String stripeSubscriptionPaymentApiModelToJson(StripeSubscriptionPaymentApiModel data) => json.encode(data.toJson());

class StripeSubscriptionPaymentApiModel {
  String? url;

  StripeSubscriptionPaymentApiModel({
    this.url,
  });

  StripeSubscriptionPaymentApiModel copyWith({
    String? url,
  }) =>
      StripeSubscriptionPaymentApiModel(
        url: url ?? this.url,
      );

  factory StripeSubscriptionPaymentApiModel.fromJson(Map<String, dynamic> json) => StripeSubscriptionPaymentApiModel(
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
  };
}
