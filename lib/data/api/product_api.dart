import 'package:dio/dio.dart';

class ProductApi {
  Dio dio;

  ProductApi({required this.dio});

  Future<Response> getProducts() async {
    return dio.get("https://api.escuelajs.co/api/v1/products");
  }
}
