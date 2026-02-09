import 'package:bloc/bloc.dart';
import 'package:shop_flutter_app/core/base_bloc.dart';
import 'package:shop_flutter_app/core/base_state.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';

import 'main_event.dart';
import 'main_state.dart';

class MainBloc extends BaseBloc<MainEvent, MainState> {
  AuthRepository authRepository;

  MainBloc(this.authRepository) : super(BaseInitState()) {
    on<SignOutEvent>(onSignOut);
  }

  Future<void> onSignOut(SignOutEvent event, Emitter<BaseState> emit) async {
    await handleEvent(
      action: () => authRepository.signOut(),
      emit: emit,
      onSuccess: (void v) => emit.call(SignOutSuccessState()),
    );
  }
}
