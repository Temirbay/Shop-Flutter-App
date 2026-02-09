part of 'home_bloc.dart';

sealed class HomeState extends BaseState {}

final class HomeProductsLoadingState extends HomeState {}

final class HomeProductsLoadedState extends HomeState {
  final List<Product> products;

  HomeProductsLoadedState({required this.products});
}