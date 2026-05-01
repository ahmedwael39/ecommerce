import 'package:ecommerce/features/products/data/models/product_model.dart';
import 'package:ecommerce/features/products/domin/entities/Product.dart';

extension ProductMapper on ProductModel {
  Product get toproduct => Product(
    sold: sold,
    images: images,
    ratingsQuantity: ratingsQuantity,
    id: id,
    title: title,
    slug: slug,
    description: description,
    quantity: quantity,
    price: price,
    imageCover: imageCover,
    category: category,
    brand: brand,
    ratingsAverage: ratingsAverage,
    createdAt: createdAt,
    updatedAt: updatedAt,
    availableColors: availableColors,
  );
}
