// To parse this JSON data, do
//
//     final availableDatesModel = availableDatesModelFromJson(jsonString);

import 'dart:convert';

AvailableDatesModel availableDatesModelFromJson(String str) =>
    AvailableDatesModel.fromJson(json.decode(str));

String availableDatesModelToJson(AvailableDatesModel data) =>
    json.encode(data.toJson());

class AvailableDatesModel {
  int? statusCode;
  bool? status;
  String? message;
  AvailableDatesData? data;

  AvailableDatesModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  AvailableDatesModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    AvailableDatesData? data,
  }) =>
      AvailableDatesModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory AvailableDatesModel.fromJson(Map<String, dynamic> json) =>
      AvailableDatesModel(
        statusCode: json["status_code"],
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : AvailableDatesData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status_code": statusCode,
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class AvailableDatesData {
  List<String>? dates;

  AvailableDatesData({
    this.dates,
  });

  AvailableDatesData copyWith({
    List<String>? dates,
  }) =>
      AvailableDatesData(
        dates: dates ?? this.dates,
      );

  factory AvailableDatesData.fromJson(Map<String, dynamic> json) =>
      AvailableDatesData(
        dates: json["dates"] == null
            ? []
            : List<String>.from(json["dates"]!.map((x) => x.toString())),
      );

  Map<String, dynamic> toJson() => {
        "dates": dates == null ? [] : List<dynamic>.from(dates!.map((x) => x)),
      };
}
