import 'package:bloc/bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'login_event.dart';

part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  final Talker talker = GetIt.I<Talker>();

  LoginBloc(this.authRepository) : super(LoginInitState()) {
    on<SignInEvent>(onSignIn);
  }

  Future<void> onSignIn(SignInEvent event, Emitter<LoginState> emit) async {
    try {
      await authRepository.signIn(event.email, event.password);
      emit.call(SignInSuccessState());
    } catch (e, st) {
      talker.handle(e, st);
      emit.call(LoginErrorState(exception: e));
    }
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    talker.handle(error, stackTrace);
    super.onError(error, stackTrace);
  }
}
