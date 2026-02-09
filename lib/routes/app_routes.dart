import 'package:auto_route/auto_route.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:shop_flutter_app/routes/app_routes.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  final AuthRepository authRepository;

  AppRouter({super.navigatorKey, required this.authRepository});

  @override
  RouteType get defaultRouteType => RouteType.material(); //.cupertino, .adaptive ..etc

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: MainRoute.page, path: '/'),
    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: ProductRoute.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: ErrorRoute.page),
    AutoRoute(page: RegisterRoute.page),
  ];

  @override
  List<AutoRouteGuard> get guards => [
    AutoRouteGuard.simple((resolver, router) {
      if (authRepository.isAuthenticated() ||
          resolver.routeName == LoginRoute.name) {
        // we continue navigation
        resolver.next();
      } else {
        // else we navigate to the Login page so we get authenticated

        // tip: use resolver.redirect to have the redirected route
        // automatically removed from the stack when the resolver is completed
        resolver.redirect(
          LoginRoute(onResult: (didLogin) => resolver.next(didLogin)),
        );
      }
    }),
    // add more guards here
  ];
}
