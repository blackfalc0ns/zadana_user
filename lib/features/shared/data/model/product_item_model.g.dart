// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductItemModel _$ProductItemModelFromJson(Map<String, dynamic> json) =>
    ProductItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      unit: json['unit'] as String,
      imageUrl: json['imageUrl'] as String,
      isAssetImage: json['isAssetImage'] as bool? ?? false,
      isFavorite: json['isFavorite'] as bool? ?? false,
      discountPercent: (json['discountPercent'] as num?)?.toInt(),
      vendorId: json['vendorId'] as String?,
      vendorName: json['vendorName'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: (json['reviewCount'] as num?)?.toInt(),
      isAvailable: json['isAvailable'] as bool? ?? true,
    );

Map<String, dynamic> _$ProductItemModelToJson(ProductItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'unit': instance.unit,
      'imageUrl': instance.imageUrl,
      'isAssetImage': instance.isAssetImage,
      'isFavorite': instance.isFavorite,
      'discountPercent': instance.discountPercent,
      'vendorId': instance.vendorId,
      'vendorName': instance.vendorName,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'isAvailable': instance.isAvailable,
    };
