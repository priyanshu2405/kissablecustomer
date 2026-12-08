// To parse this JSON data, do
//
//     final getProfileModel = getProfileModelFromJson(jsonString);

import 'dart:convert';

GetProfileModel getProfileModelFromJson(String str) => GetProfileModel.fromJson(json.decode(str));

String getProfileModelToJson(GetProfileModel data) => json.encode(data.toJson());

class GetProfileModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetProfileModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetProfileModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetProfileModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetProfileModel.fromJson(Map<String, dynamic> json) => GetProfileModel(
    statusCode: json["status_code"],
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  int? id;
  String? name;
  String? lastName;
  String? email;
  String? phoneNo;
  String? profileImage;
  BillingAddress? billingAddress;
  ShippingAddress? shippingAddress;

  Data({
    this.id,
    this.name,
    this.lastName,
    this.email,
    this.phoneNo,
    this.profileImage,
    this.billingAddress,
    this.shippingAddress,
  });

  Data copyWith({
    int? id,
    String? name,
    String? lastName,
    String? email,
    String? phoneNo,
    String? profileImage,
    BillingAddress? billingAddress,
    ShippingAddress? shippingAddress,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        lastName: lastName ?? this.lastName,
        email: email ?? this.email,
        phoneNo: phoneNo ?? this.phoneNo,
        profileImage: profileImage ?? this.profileImage,
        billingAddress: billingAddress ?? this.billingAddress,
        shippingAddress: shippingAddress ?? this.shippingAddress,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    name: json["name"],
    lastName: json["last_name"],
    email: json["email"],
    phoneNo: json["phone_no"],
    profileImage: json["profile_image"],
    billingAddress: json["billing_address"] == null ? null : BillingAddress.fromJson(json["billing_address"]),
    shippingAddress: json["shipping_address"] == null ? null : ShippingAddress.fromJson(json["shipping_address"]),
  );

  bool get hasPhone {
    final p = phoneNo?.trim() ?? '';
    return p.isNotEmpty && p != '0';
  }

  String get displayPhone => hasPhone ? phoneNo!.trim() : '';

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "last_name": lastName,
    "email": email,
    "phone_no": phoneNo,
    "profile_image": profileImage,
    "billing_address": billingAddress?.toJson(),
    "shipping_address": shippingAddress?.toJson(),
  };
}
class BillingAddress {
  int? id;
  int? orderId;
  int? userId;
  String? firstName;
  dynamic lastName;
  String? address;
  String? streetAddress;
  String? apartment;
  String? city;
  String? province;
  String? postcode;
  String? email;
  String? phone;
  String? note;
  DateTime? createdAt;
  DateTime? updatedAt;

  BillingAddress({
    this.id,
    this.orderId,
    this.userId,
    this.firstName,
    this.lastName,
    this.address,
    this.streetAddress,
    this.apartment,
    this.city,
    this.province,
    this.postcode,
    this.email,
    this.phone,
    this.note,
    this.createdAt,
    this.updatedAt,
  });

  BillingAddress copyWith({
    int? id,
    int? orderId,
    int? userId,
    String? firstName,
    dynamic lastName,
    String? address,
    String? streetAddress,
    String? apartment,
    String? city,
    String? province,
    String? postcode,
    String? email,
    String? phone,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      BillingAddress(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        userId: userId ?? this.userId,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        address: address ?? this.address,
        streetAddress: streetAddress ?? this.streetAddress,
        apartment: apartment ?? this.apartment,
        city: city ?? this.city,
        province: province ?? this.province,
        postcode: postcode ?? this.postcode,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        note: note ?? this.note,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory BillingAddress.fromJson(Map<String, dynamic> json) => BillingAddress(
    id: json["id"],
    orderId: json["order_id"],
    userId: json["user_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    address: json["address"],
    streetAddress: json["street_address"],
    apartment: json["apartment"],
    city: json["city"],
    province: json["province"],
    postcode: json["postcode"],
    email: json["email"],
    phone: json["phone"],
    note: json["note"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "user_id": userId,
    "first_name": firstName,
    "last_name": lastName,
    "address": address,
    "street_address": streetAddress,
    "apartment": apartment,
    "city": city,
    "province": province,
    "postcode": postcode,
    "email": email,
    "phone": phone,
    "note": note,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class ShippingAddress {
  int? id;
  int? orderId;
  int? userId;
  String? shipFirstName;
  dynamic shipLastName;
  String? shipAddress;
  String? shipStreetAddress;
  String? shipApartment;
  String? shipCity;
  String? shipProvince;
  String? shipPostcode;
  String? shipEmail;
  String? shipPhone;
  dynamic shipNote;
  DateTime? createdAt;
  DateTime? updatedAt;

  ShippingAddress({
    this.id,
    this.orderId,
    this.userId,
    this.shipFirstName,
    this.shipLastName,
    this.shipAddress,
    this.shipStreetAddress,
    this.shipApartment,
    this.shipCity,
    this.shipProvince,
    this.shipPostcode,
    this.shipEmail,
    this.shipPhone,
    this.shipNote,
    this.createdAt,
    this.updatedAt,
  });

  ShippingAddress copyWith({
    int? id,
    int? orderId,
    int? userId,
    String? shipFirstName,
    dynamic shipLastName,
    String? shipAddress,
    String? shipStreetAddress,
    String? shipApartment,
    String? shipCity,
    String? shipProvince,
    String? shipPostcode,
    String? shipEmail,
    String? shipPhone,
    dynamic shipNote,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      ShippingAddress(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        userId: userId ?? this.userId,
        shipFirstName: shipFirstName ?? this.shipFirstName,
        shipLastName: shipLastName ?? this.shipLastName,
        shipAddress: shipAddress ?? this.shipAddress,
        shipStreetAddress: shipStreetAddress ?? this.shipStreetAddress,
        shipApartment: shipApartment ?? this.shipApartment,
        shipCity: shipCity ?? this.shipCity,
        shipProvince: shipProvince ?? this.shipProvince,
        shipPostcode: shipPostcode ?? this.shipPostcode,
        shipEmail: shipEmail ?? this.shipEmail,
        shipPhone: shipPhone ?? this.shipPhone,
        shipNote: shipNote ?? this.shipNote,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory ShippingAddress.fromJson(Map<String, dynamic> json) => ShippingAddress(
    id: json["id"],
    orderId: json["order_id"],
    userId: json["user_id"],
    shipFirstName: json["ship_first_name"],
    shipLastName: json["ship_last_name"],
    shipAddress: json["ship_address"],
    shipStreetAddress: json["ship_street_address"],
    shipApartment: json["ship_apartment"],
    shipCity: json["ship_city"],
    shipProvince: json["ship_province"],
    shipPostcode: json["ship_postcode"],
    shipEmail: json["ship_email"],
    shipPhone: json["ship_phone"],
    shipNote: json["ship_note"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "user_id": userId,
    "ship_first_name": shipFirstName,
    "ship_last_name": shipLastName,
    "ship_address": shipAddress,
    "ship_street_address": shipStreetAddress,
    "ship_apartment": shipApartment,
    "ship_city": shipCity,
    "ship_province": shipProvince,
    "ship_postcode": shipPostcode,
    "ship_email": shipEmail,
    "ship_phone": shipPhone,
    "ship_note": shipNote,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}