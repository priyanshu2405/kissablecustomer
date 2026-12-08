// To parse this JSON data, do
//
//     final getAvailableSlotModel = getAvailableSlotModelFromJson(jsonString);

import 'dart:convert';

GetAvailableSlotModel getAvailableSlotModelFromJson(String str) => GetAvailableSlotModel.fromJson(json.decode(str));

String getAvailableSlotModelToJson(GetAvailableSlotModel data) => json.encode(data.toJson());

class GetAvailableSlotModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetAvailableSlotModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetAvailableSlotModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetAvailableSlotModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetAvailableSlotModel.fromJson(Map<String, dynamic> json) => GetAvailableSlotModel(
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
  Slots? slots;

  Data({
    this.slots,
  });

  Data copyWith({
    Slots? slots,
  }) =>
      Data(
        slots: slots ?? this.slots,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    slots: json["slots"] == null ? null : Slots.fromJson(json["slots"]),
  );

  Map<String, dynamic> toJson() => {
    "slots": slots?.toJson(),
  };
}

class Slots {
  List<Afternoon>? morning;
  List<Afternoon>? afternoon;
  List<Afternoon>? evening;
  List<Afternoon>? night;

  Slots({
    this.morning,
    this.afternoon,
    this.evening,
    this.night,
  });

  Slots copyWith({
    List<Afternoon>? morning,
    List<Afternoon>? afternoon,
    List<Afternoon>? evening,
    List<Afternoon>? night,
  }) =>
      Slots(
        morning: morning ?? this.morning,
        afternoon: afternoon ?? this.afternoon,
        evening: evening ?? this.evening,
        night: night ?? this.night,
      );

  factory Slots.fromJson(Map<String, dynamic> json) => Slots(
    morning: json["morning"] == null ? [] : List<Afternoon>.from(json["morning"]!.map((x) => Afternoon.fromJson(x))),
    afternoon: json["afternoon"] == null ? [] : List<Afternoon>.from(json["afternoon"]!.map((x) => Afternoon.fromJson(x))),
    evening: json["evening"] == null ? [] : List<Afternoon>.from(json["evening"]!.map((x) => Afternoon.fromJson(x))),
    night: json["night"] == null ? [] : List<Afternoon>.from(json["night"]!.map((x) => Afternoon.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "morning": morning == null ? [] : List<dynamic>.from(morning!.map((x) => x.toJson())),
    "afternoon": afternoon == null ? [] : List<dynamic>.from(afternoon!.map((x) => x.toJson())),
    "evening": evening == null ? [] : List<dynamic>.from(evening!.map((x) => x.toJson())),
    "night": night == null ? [] : List<dynamic>.from(night!.map((x) => x.toJson())),
  };
}



class Afternoon {
  int? id;
  String? time;
  bool? available;
  bool? book;

  Afternoon({
    this.id,
    this.time,
    this.available,
    this.book,
  });

  Afternoon copyWith({
    int? id,
    String? time,
    bool? available,
    bool? book,
  }) =>
      Afternoon(
        id: id ?? this.id,
        time: time ?? this.time,
        available: available ?? this.available,
        book: book ?? this.book,
      );

  factory Afternoon.fromJson(Map<String, dynamic> json) => Afternoon(
    id: json["id"],
    time: json["time"],
    available: json["available"],
    book: json["book"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "time": time,
    "available": available,
    "book": book,
  };
}
