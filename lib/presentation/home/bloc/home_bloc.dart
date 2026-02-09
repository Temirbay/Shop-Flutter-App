import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:shop_flutter_app/core/base_bloc.dart';
import 'package:shop_flutter_app/core/base_state.dart';
import 'package:shop_flutter_app/domain/product/products_domain_export.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends BaseBloc {
  final ProductsRepository productsRepository;

  HomeBloc(this.productsRepository) : super(BaseInitState()) {
    on<GetHomeProductsEvent>(onGetProducts);
  }

  Future<void> onGetProducts(
    GetHomeProductsEvent event,
    Emitter<BaseState> emit,
  ) async {
    if (!event.refresh) {
      emit.call(HomeProductsLoadingState());
    }

    await handleEvent(
      action: () => productsRepository.getProducts(event.refresh),
      emit: emit,
      onSuccess: (products) {
        emit(HomeProductsLoadedState(products: products));
      },
    );
  }
}
