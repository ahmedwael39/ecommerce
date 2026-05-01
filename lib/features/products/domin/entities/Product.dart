// ignore_for_file: file_names

import 'package:ecommerce/core/models/brand.dart';
import 'package:ecommerce/core/models/category_model.dart';
import 'package:equatable/equatable.dart';

class Product extends Equatable{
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

  const Product({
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
  
  @override
  
  List<Object?> get props => [id];
}
