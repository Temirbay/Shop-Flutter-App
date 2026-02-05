part of 'home_bloc.dart';

sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeProductsLoadingState extends HomeState {}

final class HomeProductsErrorState extends HomeState {
  final Object? exception;

  HomeProductsErrorState(this.exception);
}

final class HomeProductsLoadedState extends HomeState {
  final List<Product> products;

  HomeProductsLoadedState({required this.products});
}

final class HomeSignOutSuccessState extends HomeState {}

final class HomeShowSignOutDialogState extends HomeState {}
