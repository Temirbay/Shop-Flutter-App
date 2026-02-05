part of "login_bloc.dart";

sealed class LoginState {}

final class LoginInitState extends LoginState {}

final class SignInSuccessState extends LoginState {}

final class LoginErrorState extends LoginState {
  LoginErrorState({required this.exception});

  final Object? exception;
}
