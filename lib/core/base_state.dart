abstract class BaseState {}

final class BaseInitState extends BaseState {}

final class BaseErrorState extends BaseState {
  final Object? exception;

  BaseErrorState(this.exception);
}