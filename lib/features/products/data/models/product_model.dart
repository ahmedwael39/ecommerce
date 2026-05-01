import 'package:ecommerce/core/models/brand.dart';
import 'package:ecommerce/core/models/category_model.dart';

class ProductModel {
  final int sold;
  final List<String> images;

  final int ratingsQuantity;
  final String id;
  final String title;
  final String slug;
  final String description;
  final int quantity;
  final int price;
  final String imageCover;
  final CategoryModel? category;
  final Brand? brand;
  final double ratingsAverage;
  final DateTime createdAt;
  final DateTime updatedAt;

  final List<dynamic> availableColors;
  final int? priceAfterDiscount;

  const ProductModel({
    required this.sold,
    required this.images,
    required this.ratingsQuantity,
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.quantity,
    required this.price,
    required this.imageCover,
    required this.category,
    required this.brand,
    required this.ratingsAverage,
    required this.createdAt,
    required this.updatedAt,
    required this.availableColors,
    this.priceAfterDiscount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    sold: json['sold'] ?? 0,

    images: (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],

    ratingsQuantity: json['ratingsQuantity'] ?? 0,
    id: json['_id'] ?? '',
    title: json['title'] ?? '',
    slug: json['slug'] ?? '',
    description: json['description'] ?? '',
    quantity: json['quantity'] ?? 0,
    price: json['price'] ?? 0,
    imageCover: json['imageCover'] ?? '',

    category: json['category'] != null
        ? CategoryModel.fromJson(json['category'])
        : null, // أو اعمل default

    brand: json['brand'] != null
        ? Brand.fromJson(json['brand'])
        : null, // أو default

    ratingsAverage: (json['ratingsAverage'] ?? 0).toDouble(),

    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now(),

    updatedAt: json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'])
        : DateTime.now(),

    priceAfterDiscount: json['priceAfterDiscount'],

    availableColors: (json['availableColors'] as List?) ?? [],
  );
}
