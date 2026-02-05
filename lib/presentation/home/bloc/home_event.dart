part of 'home_bloc.dart';

sealed class HomeEvent {}

final class GetHomeProductsEvent extends HomeEvent {
  final Completer? completer;
  final bool refresh;

  GetHomeProductsEvent(this.refresh, this.completer);
}

final class SignOutEvent extends HomeEvent {}
