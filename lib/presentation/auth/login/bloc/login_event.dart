part of "login_bloc.dart";

sealed class LoginEvent {}

final class SignInEvent extends LoginEvent {
  final String email;
  final String password;

  SignInEvent({required this.email, required this.password});
}