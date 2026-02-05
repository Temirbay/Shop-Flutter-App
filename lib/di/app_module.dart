import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/di/api_module.dart';
import 'package:shop_flutter_app/di/firebase_module.dart';
import 'package:shop_flutter_app/di/storage_module.dart';
import 'package:shop_flutter_app/di/logging_module.dart';
import 'package:shop_flutter_app/di/network_module.dart';
import 'package:shop_flutter_app/di/repository_module.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../shop_app.dart';

Future<void> registerApp() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await registerLogging();
      await registerFirebase();
      await registerStorage();
      await registerNetwork();

      registerApi();
      registerRepositories();

      runApp(const ShopApp());
    },
    (e, st) {
      GetIt.I<Talker>().handle(e, st);
    },
  );
}
