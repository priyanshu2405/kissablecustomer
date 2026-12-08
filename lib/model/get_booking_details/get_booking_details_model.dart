// To parse this JSON data, do
//
//     final getBookingDetailsModel = getBookingDetailsModelFromJson(jsonString);

import 'dart:convert';

GetBookingDetailsModel getBookingDetailsModelFromJson(String str) => GetBookingDetailsModel.fromJson(json.decode(str));

String getBookingDetailsModelToJson(GetBookingDetailsModel data) => json.encode(data.toJson());

class GetBookingDetailsModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  GetBookingDetailsModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  GetBookingDetailsModel copyWith({
    int? statusCode,
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetBookingDetailsModel(
        statusCode: statusCode ?? this.statusCode,
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetBookingDetailsModel.fromJson(Map<String, dynamic> json) => GetBookingDetailsModel(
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
  int? bookingId;
  String? bookingGroupId;
  int? hostId;
  int? rating;
  String? orderNo;
  String? serviceAt;
  String? city;
  String? price;
  String? orderTotal;
  String? paidAmount;
  String? remainingAmount;
  String? appointment;
  String? status;
  int? petCount;
  int? petsCompleted;
  int? petsRemaining;
  bool? orderCompleted;
  String? address;
  String? latitude;
  String? longitude;
  List<Pet>? pets;
  List<Image>? images;

  Data({
    this.bookingId,
    this.bookingGroupId,
    this.hostId,
    this.rating,
    this.orderNo,
    this.serviceAt,
    this.city,
    this.price,
    this.orderTotal,
    this.paidAmount,
    this.remainingAmount,
    this.appointment,
    this.status,
    this.petCount,
    this.petsCompleted,
    this.petsRemaining,
    this.orderCompleted,
    this.address,
    this.latitude,
    this.longitude,
    this.pets,
    this.images,
  });

  Data copyWith({
    int? bookingId,
    String? bookingGroupId,
    int? hostId,
    int? rating,
    String? orderNo,
    String? serviceAt,
    String? city,
    String? price,
    String? orderTotal,
    String? paidAmount,
    String? remainingAmount,
    String? appointment,
    String? status,
    int? petCount,
    int? petsCompleted,
    int? petsRemaining,
    bool? orderCompleted,
    String? address,
    String? latitude,
    String? longitude,
    List<Pet>? pets,
    List<Image>? images,
  }) =>
      Data(
        bookingId: bookingId ?? this.bookingId,
        bookingGroupId: bookingGroupId ?? this.bookingGroupId,
        hostId: hostId ?? this.hostId,
        rating: rating ?? this.rating,
        orderNo: orderNo ?? this.orderNo,
        serviceAt: serviceAt ?? this.serviceAt,
        city: city ?? this.city,
        price: price ?? this.price,
        orderTotal: orderTotal ?? this.orderTotal,
        paidAmount: paidAmount ?? this.paidAmount,
        remainingAmount: remainingAmount ?? this.remainingAmount,
        appointment: appointment ?? this.appointment,
        status: status ?? this.status,
        petCount: petCount ?? this.petCount,
        petsCompleted: petsCompleted ?? this.petsCompleted,
        petsRemaining: petsRemaining ?? this.petsRemaining,
        orderCompleted: orderCompleted ?? this.orderCompleted,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        pets: pets ?? this.pets,
        images: images ?? this.images,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    bookingId: json["booking_id"],
    bookingGroupId: json["booking_group_id"],
    hostId: json["host_id"],
    rating: json["rating"],
    orderNo: json["order_no"],
    serviceAt: json["service_at"],
    city: json["city"],
    price: json["price"],
    orderTotal: json["order_total"],
    paidAmount: json["paid_amount"],
    remainingAmount: json["remaining_amount"],
    appointment: json["appointment"],
    status: json["status"],
    petCount: json["pet_count"],
    petsCompleted: json["pets_completed"],
    petsRemaining: json["pets_remaining"],
    orderCompleted: json["order_completed"],
    address: json["address"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    pets: json["pets"] == null ? [] : List<Pet>.from(json["pets"]!.map((x) => Pet.fromJson(x))),
    images: json["images"] == null ? [] : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "booking_group_id": bookingGroupId,
    "host_id": hostId,
    "rating": rating,
    "order_no": orderNo,
    "service_at": serviceAt,
    "city": city,
    "price": price,
    "order_total": orderTotal,
    "paid_amount": paidAmount,
    "remaining_amount": remainingAmount,
    "appointment": appointment,
    "status": status,
    "pet_count": petCount,
    "pets_completed": petsCompleted,
    "pets_remaining": petsRemaining,
    "order_completed": orderCompleted,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "pets": pets == null ? [] : List<dynamic>.from(pets!.map((x) => x.toJson())),
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
  };
}

class Pet {
  int? bookingId;
  int? petIndex;
  String? petName;
  String? petType;
  int? age;
  String? breed;
  String? health;
  int? slotId;
  String? slotTime;
  String? technician;
  String? status;
  bool? isCompleted;
  String? workStartingDate;
  String? workEndingDate;
  List<Image>? images;

  Pet({
    this.bookingId,
    this.petIndex,
    this.petName,
    this.petType,
    this.age,
    this.breed,
    this.health,
    this.slotId,
    this.slotTime,
    this.technician,
    this.status,
    this.isCompleted,
    this.workStartingDate,
    this.workEndingDate,
    this.images,
  });

  /// Images uploaded before the service (`type == 0`).
  List<Image> get beforeImages =>
      (images ?? []).where((x) => x.type == 0).toList();

  /// Images uploaded after the service (`type == 1`).
  List<Image> get afterImages =>
      (images ?? []).where((x) => x.type == 1).toList();

  Pet copyWith({
    int? bookingId,
    int? petIndex,
    String? petName,
    String? petType,
    int? age,
    String? breed,
    String? health,
    int? slotId,
    String? slotTime,
    String? technician,
    String? status,
    bool? isCompleted,
    String? workStartingDate,
    String? workEndingDate,
    List<Image>? images,
  }) =>
      Pet(
        bookingId: bookingId ?? this.bookingId,
        petIndex: petIndex ?? this.petIndex,
        petName: petName ?? this.petName,
        petType: petType ?? this.petType,
        age: age ?? this.age,
        breed: breed ?? this.breed,
        health: health ?? this.health,
        slotId: slotId ?? this.slotId,
        slotTime: slotTime ?? this.slotTime,
        technician: technician ?? this.technician,
        status: status ?? this.status,
        isCompleted: isCompleted ?? this.isCompleted,
        workStartingDate: workStartingDate ?? this.workStartingDate,
        workEndingDate: workEndingDate ?? this.workEndingDate,
        images: images ?? this.images,
      );

  factory Pet.fromJson(Map<String, dynamic> json) => Pet(
    bookingId: json["booking_id"],
    petIndex: json["pet_index"],
    petName: json["pet_name"],
    petType: json["pet_type"],
    age: json["age"],
    breed: json["breed"],
    health: json["health"],
    slotId: json["slot_id"],
    slotTime: json["slot_time"],
    technician: json["technician"],
    status: json["status"],
    isCompleted: json["is_completed"],
    workStartingDate: json["work_starting_date"],
    workEndingDate: json["work_ending_date"],
    images: json["images"] == null ? [] : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "booking_id": bookingId,
    "pet_index": petIndex,
    "pet_name": petName,
    "pet_type": petType,
    "age": age,
    "breed": breed,
    "health": health,
    "slot_id": slotId,
    "slot_time": slotTime,
    "technician": technician,
    "status": status,
    "is_completed": isCompleted,
    "work_starting_date": workStartingDate,
    "work_ending_date": workEndingDate,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
  };
}

class Image {
  String? url;
  int? type;

  Image({
    this.url,
    this.type,
  });

  Image copyWith({
    String? url,
    int? type,
  }) =>
      Image(
        url: url ?? this.url,
        type: type ?? this.type,
      );

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    url: json["url"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
    "type": type,
  };
}
