import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';

import '../domain/product/model/product.dart';
import '../domain/product/model/product_category.dart';

Future<void> registerStorage() async {
  await Hive.initFlutter();
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(ProductCategoryAdapter());

  final productsBox = await Hive.openBox<Product>("products");
  GetIt.I.registerSingleton(productsBox);
}
