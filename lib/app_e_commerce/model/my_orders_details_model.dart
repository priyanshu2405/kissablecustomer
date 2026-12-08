
import 'dart:convert';

GetMyOrdersDetailsModel getMyOrdersDetailsModelFromJson(String str) => GetMyOrdersDetailsModel.fromJson(json.decode(str));

String getMyOrdersDetailsModelToJson(GetMyOrdersDetailsModel data) => json.encode(data.toJson());

class GetMyOrdersDetailsModel {
  bool? status;
  String? message;
  Data? data;

  GetMyOrdersDetailsModel({
    this.status,
    this.message,
    this.data,
  });

  GetMyOrdersDetailsModel copyWith({
    bool? status,
    String? message,
    Data? data,
  }) =>
      GetMyOrdersDetailsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GetMyOrdersDetailsModel.fromJson(Map<String, dynamic> json) => GetMyOrdersDetailsModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  OrderInfo? orderInfo;
  Recipient? recipient;
  Shipping? shipping;
  List<OrderDetail>? orderDetails;
  PaymentDetails? paymentDetails;

  Data({
    this.orderInfo,
    this.recipient,
    this.shipping,
    this.orderDetails,
    this.paymentDetails,
  });

  Data copyWith({
    OrderInfo? orderInfo,
    Recipient? recipient,
    Shipping? shipping,
    List<OrderDetail>? orderDetails,
    PaymentDetails? paymentDetails,
  }) =>
      Data(
        orderInfo: orderInfo ?? this.orderInfo,
        recipient: recipient ?? this.recipient,
        shipping: shipping ?? this.shipping,
        orderDetails: orderDetails ?? this.orderDetails,
        paymentDetails: paymentDetails ?? this.paymentDetails,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    orderInfo: json["order_info"] == null ? null : OrderInfo.fromJson(json["order_info"]),
    recipient: json["recipient"] == null ? null : Recipient.fromJson(json["recipient"]),
    shipping: json["shipping"] == null ? null : Shipping.fromJson(json["shipping"]),
    orderDetails: json["order_details"] == null ? [] : List<OrderDetail>.from(json["order_details"]!.map((x) => OrderDetail.fromJson(x))),
    paymentDetails: json["payment_details"] == null ? null : PaymentDetails.fromJson(json["payment_details"]),
  );

  Map<String, dynamic> toJson() => {
    "order_info": orderInfo?.toJson(),
    "recipient": recipient?.toJson(),
    "shipping": shipping?.toJson(),
    "order_details": orderDetails == null ? [] : List<dynamic>.from(orderDetails!.map((x) => x.toJson())),
    "payment_details": paymentDetails?.toJson(),
  };
}

class OrderDetail {
  String? name;
  String? image;
  int? price;
  int? qty;
  int? subtotal;
  String? description;

  OrderDetail({
    this.name,
    this.image,
    this.price,
    this.qty,
    this.subtotal,
    this.description,
  });

  OrderDetail copyWith({
    String? name,
    String? image,
    int? price,
    int? qty,
    int? subtotal,
    String? description,
  }) =>
      OrderDetail(
        name: name ?? this.name,
        image: image ?? this.image,
        price: price ?? this.price,
        qty: qty ?? this.qty,
        subtotal: subtotal ?? this.subtotal,
        description: description ?? this.description,
      );

  factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
    name: json["name"],
    image: json["image"],
    price: json["price"],
    qty: json["qty"],
    subtotal: json["subtotal"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "image": image,
    "price": price,
    "qty": qty,
    "subtotal": subtotal,
    "description": description,
  };
}

class OrderInfo {
  String? orderNo;
  String? orderStatus;
  String? placedOn;
  String? orderAmount;
  String? userName;

  OrderInfo({
    this.orderNo,
    this.orderStatus,
    this.placedOn,
    this.orderAmount,
    this.userName,
  });

  OrderInfo copyWith({
    String? orderNo,
    String? orderStatus,
    String? placedOn,
    String? orderAmount,
    String? userName,
  }) =>
      OrderInfo(
        orderNo: orderNo ?? this.orderNo,
        orderStatus: orderStatus ?? this.orderStatus,
        placedOn: placedOn ?? this.placedOn,
        orderAmount: orderAmount ?? this.orderAmount,
        userName: userName ?? this.userName,
      );

  factory OrderInfo.fromJson(Map<String, dynamic> json) => OrderInfo(
    orderNo: json["order_no"],
    orderStatus: json["order_status"],
    placedOn: json["placed_on"],
    orderAmount: json["order_amount"],
    userName: json["user_name"],
  );

  Map<String, dynamic> toJson() => {
    "order_no": orderNo,
    "order_status": orderStatus,
    "placed_on": placedOn,
    "order_amount": orderAmount,
    "user_name": userName,
  };
}

class PaymentDetails {
  String? paymentType;
  String? subtotal;
  String? discount;
  String? totalAmount;
  String? deliveryCharge;

  PaymentDetails({
    this.paymentType,
    this.subtotal,
    this.discount,
    this.totalAmount,
    this.deliveryCharge,
  });

  PaymentDetails copyWith({
    String? paymentType,
    String? subtotal,
    String? discount,
    String? totalAmount,
    String? deliveryCharge,
  }) =>
      PaymentDetails(
        paymentType: paymentType ?? this.paymentType,
        subtotal: subtotal ?? this.subtotal,
        discount: discount ?? this.discount,
        totalAmount: totalAmount ?? this.totalAmount,
        deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      );

  factory PaymentDetails.fromJson(Map<String, dynamic> json) => PaymentDetails(
    paymentType: json["payment_type"],
    subtotal: json["subtotal"],
    discount: json["discount"],
    totalAmount: json["total_amount"],
    deliveryCharge: json["delivery_charge"],
  );

  Map<String, dynamic> toJson() => {
    "payment_type": paymentType,
    "subtotal": subtotal,
    "discount": discount,
    "delivery_charge": deliveryCharge,
  };
}

class Recipient {
  String? firstName;
  String? lastName;
  String? address;
  String? streetAddress;
  String? apartment;
  String? city;
  String? province;
  String? postcode;
  String? email;
  String? phone;
  String? note;

  Recipient({
    this.firstName,
    this.lastName,
    this.address,
    this.streetAddress,
    this.apartment,
    this.city,
    this.province,
    this.postcode,
    this.email,
    this.phone,
    this.note,
  });

  Recipient copyWith({
    String? firstName,
    String? lastName,
    String? address,
    String? streetAddress,
    String? apartment,
    String? city,
    String? province,
    String? postcode,
    String? email,
    String? phone,
    String? note,
  }) =>
      Recipient(
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        address: address ?? this.address,
        streetAddress: streetAddress ?? this.streetAddress,
        apartment: apartment ?? this.apartment,
        city: city ?? this.city,
        province: province ?? this.province,
        postcode: postcode ?? this.postcode,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        note: note ?? this.note,
      );

  factory Recipient.fromJson(Map<String, dynamic> json) => Recipient(
    firstName: json["first_name"],
    lastName: json["last_name"],
    address: json["address"],
    streetAddress: json["street_address"],
    apartment: json["apartment"],
    city: json["city"],
    province: json["province"],
    postcode: json["postcode"],
    email: json["email"],
    phone: json["phone"],
    note: json["note"],
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "last_name": lastName,
    "address": address,
    "street_address": streetAddress,
    "apartment": apartment,
    "city": city,
    "province": province,
    "postcode": postcode,
    "email": email,
    "phone": phone,
    "note": note,
  };
}


class Shipping {
  String? shipFirstName;
  String? shipLastName;
  String? shipAddress;
  String? shipStreetAddress;
  String? shipApartment;
  String? shipCity;
  String? shipProvince;
  String? shipPostcode;
  String? shipEmail;
  String? shipPhone;

  Shipping({
    this.shipFirstName,
    this.shipLastName,
    this.shipAddress,
    this.shipStreetAddress,
    this.shipApartment,
    this.shipCity,
    this.shipProvince,
    this.shipPostcode,
    this.shipEmail,
    this.shipPhone,
  });

  Shipping copyWith({
    String? shipFirstName,
    String? shipLastName,
    String? shipAddress,
    String? shipStreetAddress,
    String? shipApartment,
    String? shipCity,
    String? shipProvince,
    String? shipPostcode,
    String? shipEmail,
    String? shipPhone,
  }) =>
      Shipping(
        shipFirstName: shipFirstName ?? this.shipFirstName,
        shipLastName: shipLastName ?? this.shipLastName,
        shipAddress: shipAddress ?? this.shipAddress,
        shipStreetAddress: shipStreetAddress ?? this.shipStreetAddress,
        shipApartment: shipApartment ?? this.shipApartment,
        shipCity: shipCity ?? this.shipCity,
        shipProvince: shipProvince ?? this.shipProvince,
        shipPostcode: shipPostcode ?? this.shipPostcode,
        shipEmail: shipEmail ?? this.shipEmail,
        shipPhone: shipPhone ?? this.shipPhone,
      );

  factory Shipping.fromJson(Map<String, dynamic> json) => Shipping(
    shipFirstName: json["ship_first_name"],
    shipLastName: json["ship_last_name"],
    shipAddress: json["ship_address"],
    shipStreetAddress: json["ship_street_address"],
    shipApartment: json["ship_apartment"],
    shipCity: json["ship_city"],
    shipProvince: json["ship_province"],
    shipPostcode: json["ship_postcode"],
    shipEmail: json["ship_email"],
    shipPhone: json["ship_phone"],
  );

  Map<String, dynamic> toJson() => {
    "ship_first_name": shipFirstName,
    "ship_last_name": shipLastName,
    "ship_address": shipAddress,
    "ship_street_address": shipStreetAddress,
    "ship_apartment": shipApartment,
    "ship_city": shipCity,
    "ship_province": shipProvince,
    "ship_postcode": shipPostcode,
    "ship_email": shipEmail,
    "ship_phone": shipPhone,
  };
}
