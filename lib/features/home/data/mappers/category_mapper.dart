import 'package:ecommerce/core/models/category_model.dart';
import 'package:ecommerce/features/home/domin/entities/category.dart';

extension CategoryMapper on CategoryModel {
  Category get toCategory => Category(id: id, name: name, image: image);
  
}
