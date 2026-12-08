// To parse this JSON data, do
//
//     final getBookingInfoModel = getBookingInfoModelFromJson(jsonString);

import 'dart:convert';

GetBookingInfoModel getBookingInfoModelFromJson(String str) => GetBookingInfoModel.fromJson(json.decode(str));

String getBookingInfoModelToJson(GetBookingInfoModel data) => json.encode(data.toJson());

class GetBookingInfoModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetBookingInfoModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetBookingInfoModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetBookingInfoModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetBookingInfoModel.fromJson(Map<String, dynamic> json) => GetBookingInfoModel(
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
  String? price;
  String? taxPercentage;
  String? priceTotal;
  String? appointment;
  String? address;
  String? latitude;
  String? longitude;
  String? profileImage;
  int? hostRating;
  String? hostAdvanceAmount;
  String? distance;

  /// One entry per pet on the booking. Empty for legacy single-pet responses,
  /// where the pet lives in the top-level [type] / [appointment] fields.
  List<BookingInfoPet>? pets;

  Data({
    this.hostName,
    this.city,
    this.type,
    this.price,
    this.taxPercentage,
    this.priceTotal,
    this.appointment,
    this.address,
    this.latitude,
    this.longitude,
    this.profileImage,
    this.hostRating,
    this.distance,this.hostAdvanceAmount,
    this.pets,
  });

  Data copyWith({
    String? hostName,
    String? city,
    String? type,
    String? price,
    String? taxPercentage,
    String? priceTotal,
    String? appointment,
    String? address,
    String? latitude,
    String? longitude,
    String? profileImage,
    int? hostRating,
    String? distance,
    String? hostAdvanceAmount,
    List<BookingInfoPet>? pets,
  }) =>
      Data(
        hostName: hostName ?? this.hostName,
        city: city ?? this.city,
        type: type ?? this.type,
        price: price ?? this.price,
        taxPercentage: taxPercentage ?? this.taxPercentage,
        priceTotal: priceTotal ?? this.priceTotal,
        appointment: appointment ?? this.appointment,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        profileImage: profileImage ?? this.profileImage,
        hostRating: hostRating ?? this.hostRating,
        distance: distance ?? this.distance,
        hostAdvanceAmount: hostAdvanceAmount ?? this.hostAdvanceAmount,
        pets: pets ?? this.pets,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    hostName: json["host_name"],
    city: json["city"],
    type: json["type"],
    price: json["price"],
    taxPercentage: json["tax_percentage"],
    priceTotal: json["price_total"],
    appointment: json["appointment"],
    address: json["address"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    profileImage: json["profile_image"],
    hostRating: json["host_rating"],
    distance: json["distance"],
    hostAdvanceAmount: json['host_advance_amount'],
    pets:
        json["pets"] == null
            ? []
            : List<BookingInfoPet>.from(
              json["pets"]!.map((x) => BookingInfoPet.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "host_name": hostName,
    "city": city,
    "type": type,
    "price": price,
    "tax_percentage": taxPercentage,
    "price_total": priceTotal,
    "appointment": appointment,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "profile_image": profileImage,
    "host_rating": hostRating,
    "distance": distance,
    "host_advance_amount": hostAdvanceAmount,
    "pets": pets == null ? [] : List<dynamic>.from(pets!.map((x) => x.toJson())),
  };
}

/// A single pet of a (possibly multi-pet) booking. Field names differ slightly
/// between endpoints, so each one accepts the aliases the API is known to use.
class BookingInfoPet {
  int? bookingId;
  int? petIndex;
  String? petName;
  String? type;
  String? breed;
  String? age;
  String? health;
  int? slotId;
  String? slotTime;
  String? appointment;

  BookingInfoPet({
    this.bookingId,
    this.petIndex,
    this.petName,
    this.type,
    this.breed,
    this.age,
    this.health,
    this.slotId,
    this.slotTime,
    this.appointment,
  });

  factory BookingInfoPet.fromJson(Map<String, dynamic> json) => BookingInfoPet(
    bookingId: json["booking_id"],
    petIndex: json["pet_index"],
    petName: (json["pet_name"] ?? json["name"])?.toString(),
    type: (json["type"] ?? json["pet_type"] ?? json["pet_type_name"])?.toString(),
    breed: json["breed"]?.toString(),
    age: json["age"]?.toString(),
    health: json["health"]?.toString(),
    slotId: json["slot_id"],
    slotTime: (json["slot_time"] ?? json["time"])?.toString(),
    appointment: (json["appointment"] ?? json["appointment_date"])?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "pet_index": petIndex,
    "pet_name": petName,
    "type": type,
    "breed": breed,
    "age": age,
    "health": health,
    "slot_id": slotId,
    "slot_time": slotTime,
    "appointment": appointment,
  };
}
