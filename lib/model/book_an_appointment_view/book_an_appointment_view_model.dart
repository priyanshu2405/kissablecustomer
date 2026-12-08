// To parse this JSON data, do
//
//     final getBookingFormDataModel = getBookingFormDataModelFromJson(jsonString);

import 'dart:convert';

GetBookingFormDataModel getBookingFormDataModelFromJson(String str) => GetBookingFormDataModel.fromJson(json.decode(str));

String getBookingFormDataModelToJson(GetBookingFormDataModel data) => json.encode(data.toJson());

/// The API sends money either as a number (500.00) or as a string ("275.00"),
/// so every amount goes through here.
double? _toDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}

class GetBookingFormDataModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetBookingFormDataModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetBookingFormDataModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetBookingFormDataModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetBookingFormDataModel.fromJson(Map<String, dynamic> json) => GetBookingFormDataModel(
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
  String? hostName;
  String? city;
  String? type;

  /// All amounts below are PER PET — multiply by the pet count for the order.
  double? price;
  double? taxPercentage;
  double? taxPrice;
  double? priceTotal;

  /// Deposit per pet, incl. tax (`host_advance_amount`).
  double? hostAdvanceAmount;
  double? advanceBaseAmount;
  double? advanceTaxAmount;
  String? address;
  String? latitude;
  String? longitude;
  String? profileImage;
  dynamic hostRating;
  dynamic distance;
  DateTime? appointmentDate;
  List<City>? pets;
  List<City>? cities;

  Data({
    this.hostName,
    this.city,
    this.type,
    this.price,
    this.taxPercentage,
    this.taxPrice,
    this.priceTotal,
    this.hostAdvanceAmount,
    this.advanceBaseAmount,
    this.advanceTaxAmount,
    this.address,
    this.latitude,
    this.longitude,
    this.profileImage,
    this.hostRating,
    this.distance,
    this.appointmentDate,
    this.pets,
    this.cities,
  });

  Data copyWith({
    String? hostName,
    String? city,
    String? type,
    double? price,
    double? taxPercentage,
    double? taxPrice,
    double? priceTotal,
    double? hostAdvanceAmount,
    double? advanceBaseAmount,
    double? advanceTaxAmount,
    String? address,
    String? latitude,
    String? longitude,
    String? profileImage,
    dynamic hostRating,
    String? distance,
    DateTime? appointmentDate,
    List<City>? pets,
    List<City>? cities,
  }) =>
      Data(
        hostName: hostName ?? this.hostName,
        city: city ?? this.city,
        type: type ?? this.type,
        price: price ?? this.price,
        taxPercentage: taxPercentage ?? this.taxPercentage,
        taxPrice: taxPrice ?? this.taxPrice,
        priceTotal: priceTotal ?? this.priceTotal,
        hostAdvanceAmount: hostAdvanceAmount ?? this.hostAdvanceAmount,
        advanceBaseAmount: advanceBaseAmount ?? this.advanceBaseAmount,
        advanceTaxAmount: advanceTaxAmount ?? this.advanceTaxAmount,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        profileImage: profileImage ?? this.profileImage,
        hostRating: hostRating ?? this.hostRating,
        distance: distance ?? this.distance,
        appointmentDate: appointmentDate ?? this.appointmentDate,
        pets: pets ?? this.pets,
        cities: cities ?? this.cities,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    hostName: json["host_name"],
    city: json["city"],
    type: json["type"],
    price: _toDouble(json["price"]),
    taxPercentage: _toDouble(json["tax_percentage"]),
    taxPrice: _toDouble(json["tax_price"]),
    priceTotal: _toDouble(json["price_total"]),
    hostAdvanceAmount: _toDouble(json["host_advance_amount"]),
    advanceBaseAmount: _toDouble(json["advance_base_amount"]),
    advanceTaxAmount: _toDouble(json["advance_tax_amount"]),
    address: json["address"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    profileImage: json["profile_image"],
    hostRating: json["host_rating"],
    distance: json["distance"],
    // appointmentDate: json["appointment_date"] == null ? null : DateTime.parse(json["appointment_date"]),
    appointmentDate: json["appointment_date"] == null
        ? null
        : DateTime.tryParse(json["appointment_date"]),
    pets: json["pets"] == null ? [] : List<City>.from(json["pets"]!.map((x) => City.fromJson(x))),
    cities: json["cities"] == null ? [] : List<City>.from(json["cities"]!.map((x) => City.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "host_name": hostName,
    "city": city,
    "type": type,
    "price": price,
    "tax_percentage": taxPercentage,
    "tax_price": taxPrice,
    "price_total": priceTotal,
    "host_advance_amount": hostAdvanceAmount,
    "advance_base_amount": advanceBaseAmount,
    "advance_tax_amount": advanceTaxAmount,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "profile_image": profileImage,
    "host_rating": hostRating,
    "distance": distance,
    "appointment_date": "${appointmentDate!.year.toString().padLeft(4, '0')}-${appointmentDate!.month.toString().padLeft(2, '0')}-${appointmentDate!.day.toString().padLeft(2, '0')}",
    "pets": pets == null ? [] : List<dynamic>.from(pets!.map((x) => x.toJson())),
    "cities": cities == null ? [] : List<dynamic>.from(cities!.map((x) => x.toJson())),
  };
}

class City {
  int? id;
  String? name;
  bool? selected;

  City({
    this.id,
    this.name,
    this.selected,
  });

  City copyWith({
    int? id,
    String? name,
    bool? selected,
  }) =>
      City(
        id: id ?? this.id,
        name: name ?? this.name,
        selected: selected ?? this.selected,
      );

  factory City.fromJson(Map<String, dynamic> json) => City(
    id: json["id"],
    name: json["name"],
    selected: json["selected"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "selected": selected,
  };
}
