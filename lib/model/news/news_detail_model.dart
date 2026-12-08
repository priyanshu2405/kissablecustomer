// To parse this JSON data, do
//
//     final getNewsDetailModel = getNewsDetailModelFromJson(jsonString);

import 'dart:convert';

GetNewsDetailModel getNewsDetailModelFromJson(String str) => GetNewsDetailModel.fromJson(json.decode(str));

String getNewsDetailModelToJson(GetNewsDetailModel data) => json.encode(data.toJson());

class GetNewsDetailModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetNewsDetailModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetNewsDetailModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetNewsDetailModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetNewsDetailModel.fromJson(Map<String, dynamic> json) => GetNewsDetailModel(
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
  String? image;
  String? date;
  String? createdBy;
  String? title;
  String? content;

  Data({
    this.id,
    this.image,
    this.date,
    this.createdBy,
    this.title,
    this.content,
  });

  Data copyWith({
    int? id,
    String? image,
    String? date,
    String? createdBy,
    String? title,
    String? content,
  }) =>
      Data(
        id: id ?? this.id,
        image: image ?? this.image,
        date: date ?? this.date,
        createdBy: createdBy ?? this.createdBy,
        title: title ?? this.title,
        content: content ?? this.content,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    image: json["image"],
    date: json["date"],
    createdBy: json["created_by"],
    title: json["title"],
    content: json["content"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "date": date,
    "created_by": createdBy,
    "title": title,
    "content": content,
  };
}
