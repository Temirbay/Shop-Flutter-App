import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:shop_flutter_app/routes/app_routes.dart';
import 'package:shop_flutter_app/theme/theme.dart';
import 'package:talker_flutter/talker_flutter.dart';

class ShopApp extends StatefulWidget {
  const ShopApp({super.key});

  @override
  _ShopAppState createState() => _ShopAppState();
}

class _ShopAppState extends State<ShopApp> {
  final _appRouter = AppRouter(
    authRepository: GetIt.I<AuthRepository>()
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: lightTheme,
      routerConfig: _appRouter.config(
        navigatorObservers: () => [
          TalkerRouteObserver(GetIt.I<Talker>())
        ],
      ),
    );
  }
}
