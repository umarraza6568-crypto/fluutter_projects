import 'package:ecommerce_practice_project/features/products/domain/entities.dart';

abstract class ProuctRepository  {
  Future<List<ProductEntities>> getProducts();
  
}