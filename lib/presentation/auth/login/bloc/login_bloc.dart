import 'package:bloc/bloc.dart';
import 'package:shop_flutter_app/core/base_state.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:shop_flutter_app/core/base_bloc.dart';

part 'login_event.dart';

part 'login_state.dart';

class LoginBloc extends BaseBloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc(this.authRepository) : super(BaseInitState()) {
    on<SignInEvent>(onSignIn);
  }

  Future<void> onSignIn(SignInEvent event, Emitter<BaseState> emit) async {
    await handleEvent(
      action: () => authRepository.signIn(event.email, event.password),
      emit: emit,
      onSuccess: (credential) {
        emit.call(SignInSuccessState());
      },
    );
  }
}
