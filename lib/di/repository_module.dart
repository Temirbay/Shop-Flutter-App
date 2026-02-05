import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../data/api/product_api.dart';
import '../data/repository/auth_repository_impl.dart';
import '../data/repository/products_repository_impl.dart';
import '../domain/product/model/product.dart';
import '../domain/product/repository/auth_repository.dart';
import '../domain/product/repository/products_repository.dart';

void registerRepositories() {
  GetIt.I.registerSingleton<ProductsRepository>(
    ProductsRepositoryImpl(
      api: GetIt.I<ProductApi>(),
      productsBox: GetIt.I<Box<Product>>(),
    ),
  );
  GetIt.I.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(firebaseAuth: GetIt.I<FirebaseAuth>()),
  );
}
