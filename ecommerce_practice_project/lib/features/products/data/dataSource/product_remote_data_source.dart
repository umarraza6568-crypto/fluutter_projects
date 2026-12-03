import 'package:dio/dio.dart';
import 'package:ecommerce_practice_project/features/products/data/maodel/product_model.dart';

class ProductRemoteDataSource{

  ProductRemoteDataSource(this._dio);
  final Dio _dio;

  Future<List<ProductModel>> getProducts() async{
    final result = await _dio.get('/products');
    final data = result.data as List<dynamic>;

    return data.map((item)=>ProductModel.fromJson(
        item as Map<String,dynamic>
    )).toList();
  }
}