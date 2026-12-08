// To parse this JSON data, do
//
//     final bookNowModel = bookNowModelFromJson(jsonString);

import 'dart:convert';

BookNowModel bookNowModelFromJson(String str) =>
    BookNowModel.fromJson(json.decode(str));

String bookNowModelToJson(BookNowModel data) => json.encode(data.toJson());

double? _toDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}

class BookNowModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  BookNowModel({this.statusCode, this.status, this.message, this.data});

  factory BookNowModel.fromJson(Map<String, dynamic> json) => BookNowModel(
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
  /// Primary booking id — the one every follow-up call (agreement, payment,
  /// booking_info) is made with.
  int? bookingId;
  String? bookingGroupId;
  String? orderNo;
  int? petCount;
  double? orderTotal;
  double? depositPerPet;

  /// deposit_per_pet x pet_count — this is the amount to charge now.
  double? advancePayable;
  double? remainingAmount;
  List<BookedPet>? pets;

  Data({
    this.bookingId,
    this.bookingGroupId,
    this.orderNo,
    this.petCount,
    this.orderTotal,
    this.depositPerPet,
    this.advancePayable,
    this.remainingAmount,
    this.pets,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    bookingId: json["booking_id"],
    bookingGroupId: json["booking_group_id"]?.toString(),
    orderNo: json["order_no"]?.toString(),
    petCount: json["pet_count"],
    orderTotal: _toDouble(json["order_total"]),
    depositPerPet: _toDouble(json["deposit_per_pet"]),
    advancePayable: _toDouble(json["advance_payable"]),
    remainingAmount: _toDouble(json["remaining_amount"]),
    pets:
        json["pets"] == null
            ? []
            : List<BookedPet>.from(
              json["pets"]!.map((x) => BookedPet.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "booking_group_id": bookingGroupId,
    "order_no": orderNo,
    "pet_count": petCount,
    "order_total": orderTotal,
    "deposit_per_pet": depositPerPet,
    "advance_payable": advancePayable,
    "remaining_amount": remainingAmount,
    "pets": pets == null ? [] : List<dynamic>.from(pets!.map((x) => x.toJson())),
  };
}

/// One row of the server's pet → slot mapping. Slots are assigned
/// chronologically, not in the order they were sent, so the times shown to the
/// user after booking must come from here.
class BookedPet {
  int? bookingId;
  int? petIndex;
  String? petName;
  int? slotId;
  String? slotTime;

  BookedPet({
    this.bookingId,
    this.petIndex,
    this.petName,
    this.slotId,
    this.slotTime,
  });

  factory BookedPet.fromJson(Map<String, dynamic> json) => BookedPet(
    bookingId: json["booking_id"],
    petIndex: json["pet_index"],
    petName: json["pet_name"],
    slotId: json["slot_id"],
    slotTime: json["slot_time"],
  );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "pet_index": petIndex,
    "pet_name": petName,
    "slot_id": slotId,
    "slot_time": slotTime,
  };
}
