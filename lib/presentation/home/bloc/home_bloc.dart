import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/domain/product/products_domain_export.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ProductsRepository productsRepository;
  final AuthRepository authRepository;

  final Talker talker = GetIt.I<Talker>();

  HomeBloc(this.productsRepository, this.authRepository)
    : super(HomeInitial()) {
    on<GetHomeProductsEvent>(onGetProducts);
    on<SignOutEvent>(onSignOut);
  }

  Future<void> onSignOut(SignOutEvent event, Emitter<HomeState> emit) async {
    try {
      await authRepository.signOut();
      emit.call(HomeSignOutSuccessState());
    } catch (e, st) {
      talker.handle(e, st);
      emit.call(HomeProductsErrorState(e));
    }
  }

  Future<void> onGetProducts(
    GetHomeProductsEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (!event.refresh) {
      emit.call(HomeProductsLoadingState());
    }
    try {
      final products = await productsRepository.getProducts(event.refresh);
      emit.call(HomeProductsLoadedState(products: products));
    } catch (e, st) {
      talker.handle(e, st);
      emit.call(HomeProductsErrorState(e));
    } finally {
      event.completer?.complete();
    }
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    talker.handle(error, stackTrace);
    super.onError(error, stackTrace);
  }
}
