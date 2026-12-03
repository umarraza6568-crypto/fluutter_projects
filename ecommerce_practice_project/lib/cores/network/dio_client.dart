import 'package:dio/dio.dart';

class DioClient
{
  DioClient() : dio = Dio(
    BaseOptions(baseUrl: 'https://fakestoreapi.com',
    connectTimeout: Duration(seconds: 15),
    receiveTimeout: Duration(seconds: 15),
    headers: {
      'Accept':'application/json'
    }
    ), 
  );
  final Dio dio;
}