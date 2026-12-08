// To parse this JSON data, do
//
//     final getUserHomeDataModel = getUserHomeDataModelFromJson(jsonString);

import 'dart:convert';

GetUserHomeDataModel getUserHomeDataModelFromJson(String str) => GetUserHomeDataModel.fromJson(json.decode(str));

String getUserHomeDataModelToJson(GetUserHomeDataModel data) => json.encode(data.toJson());

class GetUserHomeDataModel {
  int? statusCode;
  bool? status;
  String? message;
  int? totalCount;
  int? currentPage;
  int? limit;
  List<Datum>? data;

  GetUserHomeDataModel({
    this.statusCode,
    this.status,
    this.message,
    this.totalCount,
    this.currentPage,
    this.limit,
    this.data,
  });

  GetUserHomeDataModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    int? totalCount,
    int? currentPage,
    int? limit,
    List<Datum>? data,
  }) =>
      GetUserHomeDataModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        totalCount: totalCount ?? this.totalCount,
        currentPage: currentPage ?? this.currentPage,
        limit: limit ?? this.limit,
        data: data ?? this.data,
      );

  factory GetUserHomeDataModel.fromJson(Map<String, dynamic> json) => GetUserHomeDataModel(
    statusCode: json["status_code"],
    status: json["status"],
    message: json["message"],
    totalCount: json["total_count"],
    currentPage: json["current_page"],
    limit: json["limit"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status": status,
    "message": message,
    "total_count": totalCount,
    "current_page": currentPage,
    "limit": limit,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  // int? bookingId;
  int? id;
  String? name;
  String? profileImage;
  String? address;
  double? rating;
  dynamic distance;
  String? latitude;
  String? longitude;

  Datum({
    // this.bookingId,
    this.id,
    this.name,
    this.profileImage,
    this.address,
    this.rating,
    this.distance,
    this.latitude,
    this.longitude,
  });

  Datum copyWith({
    // int? bookingId,
    int? id,
    String? name,
    String? profileImage,
    String? address,
    double? rating,
    dynamic distance,
    String? latitude,
    String? longitude,
  }) =>
      Datum(
        // bookingId: bookingId ?? this.bookingId,
        id: id ?? this.id,
        name: name ?? this.name,
        profileImage: profileImage ?? this.profileImage,
        address: address ?? this.address,
        rating: rating ?? this.rating,
        distance: distance ?? this.distance,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    // bookingId: json["booking_id"],
    id: json["id"],
    name: json["name"],
    profileImage: json["profile_image"],
    address: json["address"],
    rating: json["rating"]?.toDouble(),
    distance: json["distance"],
    latitude: json["latitude"],
    longitude: json["longitude"],
  );

  Map<String, dynamic> toJson() => {
    // "booking_id": bookingId,
    "id": id,
    "name": name,
    "profile_image": profileImage,
    "address": address,
    "rating": rating,
    "distance": distance,
    "latitude": latitude,
    "longitude": longitude,
  };
}
