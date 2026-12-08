// To parse this JSON data, do
//
//     final getAgreementFormDataModel = getAgreementFormDataModelFromJson(jsonString);

import 'dart:convert';

GetAgreementFormDataModel getAgreementFormDataModelFromJson(String str) =>
    GetAgreementFormDataModel.fromJson(json.decode(str));

String getAgreementFormDataModelToJson(GetAgreementFormDataModel data) =>
    json.encode(data.toJson());

class GetAgreementFormDataModel {
  int? statusCode;
  bool? status;
  String? message;
  AgreementFormData? data;

  GetAgreementFormDataModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory GetAgreementFormDataModel.fromJson(Map<String, dynamic> json) =>
      GetAgreementFormDataModel(
        statusCode: json["status_code"],
        status: json["status"],
        message: json["message"],
        data:
            json["data"] == null
                ? null
                : AgreementFormData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class AgreementFormData {
  /// Primary booking id of the order — any pet's id resolves to the same order.
  int? bookingId;
  int? petCount;
  String? appointmentDate;

  // Fields shared by every pet of the order.
  String? yourName;
  String? residence;
  String? phone;
  String? email;
  String? signature;
  bool? agree;

  // First pet, repeated at the top level for older builds. Prefer [pets].
  String? petName;
  String? age;
  String? breed;
  String? health;

  /// One entry per pet — this is what the booking form is rebuilt from.
  List<AgreementFormPet>? pets;

  AgreementFormData({
    this.bookingId,
    this.petCount,
    this.appointmentDate,
    this.yourName,
    this.residence,
    this.phone,
    this.email,
    this.signature,
    this.agree,
    this.petName,
    this.age,
    this.breed,
    this.health,
    this.pets,
  });

  factory AgreementFormData.fromJson(Map<String, dynamic> json) =>
      AgreementFormData(
        bookingId: json["booking_id"],
        petCount: json["pet_count"],
        appointmentDate: json["appointment_date"]?.toString(),
        yourName: json["your_name"]?.toString(),
        residence: json["residence"]?.toString(),
        phone: json["phone"]?.toString(),
        email: json["email"]?.toString(),
        signature: json["signature"]?.toString(),
        // `agree` comes back as 1/0.
        agree:
            json["agree"] == null
                ? null
                : (json["agree"] == true ||
                    json["agree"] == 1 ||
                    json["agree"].toString() == "1"),
        petName: json["pet_name"]?.toString(),
        age: json["age"]?.toString(),
        breed: json["breed"]?.toString(),
        health: json["health"]?.toString(),
        pets:
            json["pets"] == null
                ? []
                : List<AgreementFormPet>.from(
                  json["pets"]!.map((x) => AgreementFormPet.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "pet_count": petCount,
    "appointment_date": appointmentDate,
    "your_name": yourName,
    "residence": residence,
    "phone": phone,
    "email": email,
    "signature": signature,
    "agree": agree == true ? 1 : 0,
    "pet_name": petName,
    "age": age,
    "breed": breed,
    "health": health,
    "pets": pets == null ? [] : List<dynamic>.from(pets!.map((x) => x.toJson())),
  };
}

class AgreementFormPet {
  int? bookingId;
  int? petIndex;
  int? petType;
  String? petName;
  String? age;
  String? breed;
  String? health;
  int? slotId;
  String? slotTime;

  AgreementFormPet({
    this.bookingId,
    this.petIndex,
    this.petType,
    this.petName,
    this.age,
    this.breed,
    this.health,
    this.slotId,
    this.slotTime,
  });

  factory AgreementFormPet.fromJson(Map<String, dynamic> json) =>
      AgreementFormPet(
        bookingId: json["booking_id"],
        petIndex: json["pet_index"],
        petType:
            json["pet_type"] is int
                ? json["pet_type"]
                : int.tryParse(json["pet_type"]?.toString() ?? ""),
        petName: json["pet_name"]?.toString(),
        age: json["age"]?.toString(),
        breed: json["breed"]?.toString(),
        health: json["health"]?.toString(),
        slotId:
            json["slot_id"] is int
                ? json["slot_id"]
                : int.tryParse(json["slot_id"]?.toString() ?? ""),
        slotTime: json["slot_time"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "pet_index": petIndex,
    "pet_type": petType,
    "pet_name": petName,
    "age": age,
    "breed": breed,
    "health": health,
    "slot_id": slotId,
    "slot_time": slotTime,
  };
}
