import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:talker_bloc_logger/talker_bloc_logger_observer.dart';
import 'package:talker_bloc_logger/talker_bloc_logger_settings.dart';
import 'package:talker_flutter/talker_flutter.dart';

Future<void> registerLogging() async {
  final talker =
      TalkerFlutter.init(); // Для форматирования ошибок в зависимоисти от платформы
  GetIt.I.registerSingleton(talker);

  Bloc.observer = TalkerBlocObserver(
    talker: GetIt.I<Talker>(),
    settings: TalkerBlocLoggerSettings(
      printEventFullData: false,
      printStateFullData: false,
    ),
  );

  FlutterError.onError = (details) =>
      GetIt.I<Talker>().handle(details.exception, details.stack);
}
