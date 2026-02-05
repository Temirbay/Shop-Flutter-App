import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:shop_flutter_app/domain/product/products_domain_export.dart';
import 'package:shop_flutter_app/data/products_data_export.dart';
import 'package:talker_flutter/talker_flutter.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  ProductsRepositoryImpl({required this.api, required this.productsBox});

  ProductApi api;
  Box<Product> productsBox;

  Talker talker = GetIt.I<Talker>();

  @override
  Future<List<Product>> getProducts(force) async {
    final cachedProducts = productsBox.values.toList();
    if (force || cachedProducts.isEmpty) {
      final fetchedProducts = await fetchProducts();
      saveProducts(fetchedProducts);
      talker.debug("fetch products from network: $fetchedProducts");
      return fetchProducts();
    } else {
      talker.debug("get local products: $cachedProducts");
      return cachedProducts;
    }
  }

  Future<List<Product>> fetchProducts() async {
    final response = await api.getProducts();

    final List<Product> products = (response.data as List<dynamic>)
        .map<Product>((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();

    return products;
  }

  void saveProducts(List<Product> products) {
    productsBox.clear();
    productsBox.addAll(products);
  }
}
