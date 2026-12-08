// To parse this JSON data, do
//
//     final getProductDetailsModel = getProductDetailsModelFromJson(jsonString);

import 'dart:convert';

GetProductDetailsModel getProductDetailsModelFromJson(String str) => GetProductDetailsModel.fromJson(json.decode(str));

String getProductDetailsModelToJson(GetProductDetailsModel data) => json.encode(data.toJson());

class GetProductDetailsModel {
  bool? status;
  String? message;
  RelatedProduct? data;
  List<ProductImage>? productImages;
  List<RelatedProduct>? relatedCategory;

  GetProductDetailsModel({
    this.status,
    this.message,
    this.data,
    this.productImages,
    this.relatedCategory,
  });

  GetProductDetailsModel copyWith({
    bool? status,
    String? message,
    RelatedProduct? data,
    List<ProductImage>? productImages,
    List<RelatedProduct>? relatedCategory,
  }) =>
      GetProductDetailsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
        productImages: productImages ?? this.productImages,
        relatedCategory: relatedCategory ?? this.relatedCategory,
      );

  factory GetProductDetailsModel.fromJson(Map<String, dynamic> json) => GetProductDetailsModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : RelatedProduct.fromJson(json["data"]),
    productImages: json["product_images"] == null ? [] : List<ProductImage>.from(json["product_images"]!.map((x) => ProductImage.fromJson(x))),
    relatedCategory: json["related_category"] == null ? [] : List<RelatedProduct>.from(json["related_category"]!.map((x) => RelatedProduct.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "product_images": productImages == null ? [] : List<dynamic>.from(productImages!.map((x) => x.toJson())),
    "related_category": relatedCategory == null ? [] : List<dynamic>.from(relatedCategory!.map((x) => x.toJson())),
  };
}

class RelatedProduct {
  int? id;
  int? brandId;
  String? name;
  String? image;
  int? categoryId;
  int? subcategoryId;
  String? price;
  int? oferPrice;
  int? totalQty;
  String? description;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;
  String? availability;
  String? discount;

  RelatedProduct({
    this.id,
    this.brandId,
    this.name,
    this.image,
    this.categoryId,
    this.subcategoryId,
    this.price,
    this.oferPrice,
    this.totalQty,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.availability,
    this.discount,
  });

  RelatedProduct copyWith({
    int? id,
    int? brandId,
    String? name,
    String? image,
    int? categoryId,
    int? subcategoryId,
    String? price,
    int? oferPrice,
    int? totalQty,
    String? description,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
    String? availability,
    String? discount,
  }) =>
      RelatedProduct(
        id: id ?? this.id,
        brandId: brandId ?? this.brandId,
        name: name ?? this.name,
        image: image ?? this.image,
        categoryId: categoryId ?? this.categoryId,
        subcategoryId: subcategoryId ?? this.subcategoryId,
        price: price ?? this.price,
        oferPrice: oferPrice ?? this.oferPrice,
        totalQty: totalQty ?? this.totalQty,
        description: description ?? this.description,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        availability: availability ?? this.availability,
        discount: discount ?? this.discount,
      );

  factory RelatedProduct.fromJson(Map<String, dynamic> json) => RelatedProduct(
    id: json["id"],
    brandId: json["brand_id"],
    name: json["name"],
    image: json["image"],
    categoryId: json["category_id"],
    subcategoryId: json["subcategory_id"],
    price: json["price"],
    oferPrice: json["ofer_price"],
    totalQty: json["total_qty"],
    description: json["description"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    availability: json["Availability"],
    discount: json["discount"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "brand_id": brandId,
    "name": name,
    "image": image,
    "category_id": categoryId,
    "subcategory_id": subcategoryId,
    "price": price,
    "ofer_price": oferPrice,
    "total_qty": totalQty,
    "description": description,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "deleted_at": deletedAt,
    "Availability": availability,
    "discount": discount,
  };
}

class ProductImage {
  String? imageUrl;

  ProductImage({
    this.imageUrl,
  });

  ProductImage copyWith({
    String? imageUrl,
  }) =>
      ProductImage(
        imageUrl: imageUrl ?? this.imageUrl,
      );

  factory ProductImage.fromJson(Map<String, dynamic> json) => ProductImage(
    imageUrl: json["image_url"],
  );

  Map<String, dynamic> toJson() => {
    "image_url": imageUrl,
  };
}
