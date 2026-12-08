// To parse this JSON data, do
//
//     final getRatingModel = getRatingModelFromJson(jsonString);

import 'dart:convert';

GetRatingModel getRatingModelFromJson(String str) => GetRatingModel.fromJson(json.decode(str));

String getRatingModelToJson(GetRatingModel data) => json.encode(data.toJson());

class GetRatingModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetRatingModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetRatingModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetRatingModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetRatingModel.fromJson(Map<String, dynamic> json) => GetRatingModel(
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
  int? bookingId;
  int? hostId;
  int? rating;
  String? comment;

  Data({
    this.id,
    this.bookingId,
    this.hostId,
    this.rating,
    this.comment,
  });

  Data copyWith({
    int? id,
    int? bookingId,
    int? hostId,
    int? rating,
    String? comment,
  }) =>
      Data(
        id: id ?? this.id,
        bookingId: bookingId ?? this.bookingId,
        hostId: hostId ?? this.hostId,
        rating: rating ?? this.rating,
        comment: comment ?? this.comment,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    bookingId: json["booking_id"],
    hostId: json["host_id"],
    rating: json["rating"],
    comment: json["comment"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "booking_id": bookingId,
    "host_id": hostId,
    "rating": rating,
    "comment": comment,
  };
}
