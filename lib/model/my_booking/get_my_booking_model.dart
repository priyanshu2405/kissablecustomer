// To parse this JSON data, do
//
//     final getMyBookingModel = getMyBookingModelFromJson(jsonString);

import 'dart:convert';

GetMyBookingModel getMyBookingModelFromJson(String str) => GetMyBookingModel.fromJson(json.decode(str));

String getMyBookingModelToJson(GetMyBookingModel data) => json.encode(data.toJson());

class GetMyBookingModel {
  int? statusCode;
  bool? status;
  String? message;
  List<Datum>? data;

  GetMyBookingModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetMyBookingModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    List<Datum>? data,
  }) =>
      GetMyBookingModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetMyBookingModel.fromJson(Map<String, dynamic> json) => GetMyBookingModel(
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
  int? bookingId;
  int? hostId;
  int? rating;
  String? orderNo;
  String? price;
  String? appointmentDate;
  String? appointmentTime;
  String? appointmentTimeEnd;
  String? bookStatus;
  int? isPayment;
  int? petCount;
  String? petNames;
  String? orderTotal;
  String? paidAmount;
  String? remainingAmount;
  int? petsCompleted;
  int? petsRemaining;
  bool? orderCompleted;

  Datum({
    this.bookingId,
    this.hostId,
    this.rating,
    this.orderNo,
    this.price,
    this.appointmentDate,
    this.appointmentTime,
    this.appointmentTimeEnd,
    this.bookStatus,
    this.isPayment,
    this.petCount,
    this.petNames,
    this.orderTotal,
    this.paidAmount,
    this.remainingAmount,
    this.petsCompleted,
    this.petsRemaining,
    this.orderCompleted,
  });

  /// `book_status` sent by the API is the least advanced pet status, and is
  /// only "Completed" once every pet of the order is completed.
  bool get isPending => (bookStatus ?? "").toLowerCase() == "pending";

  bool get isCompleted =>
      orderCompleted == true || (bookStatus ?? "").toLowerCase() == "completed";

  /// Amount that still has to be paid, as a number.
  double get remainingAmountValue =>
      double.tryParse((remainingAmount ?? "").toString()) ?? 0.0;

  /// `appointment_time - appointment_time_end`, or just `appointment_time`
  /// when the end time is empty.
  String get appointmentTimeRange {
    final start = (appointmentTime ?? "").trim();
    final end = (appointmentTimeEnd ?? "").trim();
    if (start.isEmpty) return end;
    if (end.isEmpty) return start;
    return "$start - $end";
  }

  static int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }

  static bool? _toBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value.toString().toLowerCase();
    if (text == "true" || text == "1") return true;
    if (text == "false" || text == "0") return false;
    return null;
  }

  static String? _toStr(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    return value.toString();
  }

  /// `pet_names` may arrive either as a list or as an already joined string.
  static String? _toNames(dynamic value) {
    if (value == null) return null;
    if (value is List) {
      return value
          .where((e) => e != null && e.toString().trim().isNotEmpty)
          .map((e) => e.toString().trim())
          .join(", ");
    }
    return value.toString();
  }

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    bookingId: _toInt(json["booking_id"]),
    hostId: _toInt(json["host_id"]),
    rating: _toInt(json["rating"]),
    orderNo: _toStr(json["order_no"]),
    price: _toStr(json["price"]),
    appointmentDate: _toStr(json["appointment_date"]),
    appointmentTime: _toStr(json["appointment_time"]),
    appointmentTimeEnd: _toStr(json["appointment_time_end"]),
    bookStatus: _toStr(json["book_status"]),
    isPayment: _toInt(json["is_payment"]),
    petCount: _toInt(json["pet_count"]),
    petNames: _toNames(json["pet_names"]),
    orderTotal: _toStr(json["order_total"]),
    paidAmount: _toStr(json["paid_amount"]),
    remainingAmount: _toStr(json["remaining_amount"]),
    petsCompleted: _toInt(json["pets_completed"]),
    petsRemaining: _toInt(json["pets_remaining"]),
    orderCompleted: _toBool(json["order_completed"]),
  );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "host_id": hostId,
    "rating": rating,
    "order_no": orderNo,
    "price": price,
    "appointment_date": appointmentDate,
    "appointment_time": appointmentTime,
    "appointment_time_end": appointmentTimeEnd,
    "book_status": bookStatus,
    "is_payment": isPayment,
    "pet_count": petCount,
    "pet_names": petNames,
    "order_total": orderTotal,
    "paid_amount": paidAmount,
    "remaining_amount": remainingAmount,
    "pets_completed": petsCompleted,
    "pets_remaining": petsRemaining,
    "order_completed": orderCompleted,
  };
}
