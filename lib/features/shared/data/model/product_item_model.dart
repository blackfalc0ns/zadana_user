import 'package:json_annotation/json_annotation.dart';
part 'product_item_model.g.dart';
@JsonSerializable()
class ProductItemModel {
  final String id;
  final String name;
  final double price;
  final String unit;
  final String imageUrl;
  final bool isAssetImage;
  bool isFavorite;
  final int? discountPercent;
  final String? vendorId;
  final String? vendorName;
  final double? rating;
  final int? reviewCount;
  final bool isAvailable;

  ProductItemModel({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.imageUrl,
    this.isAssetImage = false,
    this.isFavorite = false,
    this.discountPercent,
    this.vendorId,
    this.vendorName,
    this.rating,
    this.reviewCount,
    this.isAvailable = true,
  });

    factory ProductItemModel.fromJson(Map<String, dynamic> json) => _$ProductItemModelFromJson(json);
  
  // Nesneden JSON'a
  Map<String, dynamic> toJson() => _$ProductItemModelToJson(this);
}

class ProductSection {
  final String title;
  final List<ProductItemModel> products;

  ProductSection({
    required this.title,
    required this.products,
  });
}
