// To parse this JSON data, do
//
//     final getNewsModel = getNewsModelFromJson(jsonString);

import 'dart:convert';

GetNewsModel getNewsModelFromJson(String str) => GetNewsModel.fromJson(json.decode(str));

String getNewsModelToJson(GetNewsModel data) => json.encode(data.toJson());

class GetNewsModel {
  int? statusCode;
  bool? status;
  String? message;
  List<Datum>? data;

  GetNewsModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetNewsModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    List<Datum>? data,
  }) =>
      GetNewsModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetNewsModel.fromJson(Map<String, dynamic> json) => GetNewsModel(
    statusCode: json["status_code"],
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? id;
  String? image;
  String? date;
  String? createdBy;
  String? title;

  Datum({
    this.id,
    this.image,
    this.date,
    this.createdBy,
    this.title,
  });

  Datum copyWith({
    int? id,
    String? image,
    String? date,
    String? createdBy,
    String? title,
  }) =>
      Datum(
        id: id ?? this.id,
        image: image ?? this.image,
        date: date ?? this.date,
        createdBy: createdBy ?? this.createdBy,
        title: title ?? this.title,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    image: json["image"],
    date: json["date"],
    createdBy: json["created_by"],
    title: json["title"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "date": date,
    "created_by": createdBy,
    "title": title,
  };
}
