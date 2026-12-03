import 'package:ecommerce_practice_project/features/products/data/dataSource/product_remote_data_source.dart';
import 'package:ecommerce_practice_project/features/products/domain/entities.dart';

import '../repository/prouct_repository.dart';
class ProductImplRepository implements ProuctRepository{
  ProductImplRepository(this._remoteDataSource);
  final ProductRemoteDataSource _remoteDataSource;

  @override
  Future<List<ProductEntities>> getProducts() async {
    return _remoteDataSource.getProducts();
    
  }

}