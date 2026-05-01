
import 'package:ecommerce/core/models/metadata.dart';
import 'package:ecommerce/features/products/data/models/product_model.dart';



class ProductResponse {
  final int results;
  final Metadata? metadata;
  final List<ProductModel> data;

  const ProductResponse({required this.results, required this.metadata, required this.data});

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
  final productsList = json['data'] as List? ?? [];

  return ProductResponse(
    results: json['results'] ?? 0,

    metadata: json['metadata'] != null
        ? Metadata.fromJson(json['metadata'])
        : null,

    data: productsList
        .map((e) => ProductModel.fromJson(e))
        .toList(),
  );
}

}
