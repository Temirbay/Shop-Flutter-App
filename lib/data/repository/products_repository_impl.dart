import 'package:firebase_database/firebase_database.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:shop_flutter_app/domain/product/products_domain_export.dart';
import 'package:talker_flutter/talker_flutter.dart';

class ProductsRepositoryImpl extends ProductsRepository {
  ProductsRepositoryImpl({required this.database, required this.box});

  FirebaseDatabase database;
  Box<Product> box;

  Talker talker = GetIt.I<Talker>();

  @override
  Future<List<Product>> getProducts(bool force) async {
    final cachedProducts = box.values.toList();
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
    final ref = database.ref("products");
    final response = await ref.get();

    if (!response.exists || response.value == null) return [];

    final List<Product> products = (response.value as Map<dynamic, dynamic>)
        .entries
        .map<Product>((e) {
          final value = Map<String, dynamic>.from(e.value as Map);
          return Product.fromJson(value);
        })
        .toList();

    return products;
  }

  void saveProducts(List<Product> products) {
    box.clear();
    box.addAll(products);
  }

  @override
  Future<void> addProduct(Product product) async {
    final ref = database.ref("products").push();
    await ref.set(product.toJson());
  }
}
