import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/core/base_state.dart';
import 'package:talker_flutter/talker_flutter.dart';

abstract class BaseBloc<E, S> extends Bloc<E, BaseState> {
  BaseBloc(super.initialState);

  final talker = GetIt.I<Talker>();

  Future<void> handleEvent<T>({
    required Future<T> Function() action,
    required Emitter<BaseState> emit,
    void Function(T data)? onSuccess,
  }) async {
    try {
      final data = await action();
      if (onSuccess != null) {
        onSuccess(data);
      }
    } catch (e, st) {
      talker.handle(e, st);
      emit(BaseErrorState(e));
    }
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    talker.handle(error, stackTrace);
    super.onError(error, stackTrace);
  }
}
