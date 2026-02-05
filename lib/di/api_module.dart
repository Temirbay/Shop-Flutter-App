import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../data/api/product_api.dart';

void registerApi() {
  GetIt.I.registerSingleton<ProductApi>(ProductApi(dio: GetIt.I<Dio>()));
}
