import '../model/product.dart';

abstract class ProductsRepository {
  Future<List<Product>> getProducts(bool force);
}
