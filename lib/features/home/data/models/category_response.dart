import 'package:ecommerce/core/models/category_model.dart';
import 'package:ecommerce/core/models/metadata.dart';

class CategoryResponse {
  final int results;
  final Metadata metadata;
  final List<CategoryModel> data;

  const CategoryResponse({
    required this.results,
    required this.metadata,
    required this.data,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      results: json['results'] ?? 0,
      
      metadata: Metadata.fromJson(
        (json['metadata'] ?? {}) as Map<String, dynamic>,
      ),

      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => CategoryModel.fromJson(e))
          .toList(),
    );
  }
}