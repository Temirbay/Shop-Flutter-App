import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:shop_flutter_app/presentation/error/error_screen.dart';
import 'package:shop_flutter_app/presentation/home/bloc/home_bloc.dart';
import 'package:shop_flutter_app/domain/product/products_domain_export.dart';
import 'package:shop_flutter_app/routes/app_routes.gr.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'home_product_tile.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeBloc bloc = HomeBloc(
    GetIt.I<ProductsRepository>(),
    GetIt.I<AuthRepository>(),
  );
  
  @override
  void initState() {
    super.initState();
    bloc.add(GetHomeProductsEvent(true, null));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Shop App"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TalkerScreen(talker: GetIt.I<Talker>()),
                ),
              );
            },
            icon: Icon(Icons.info),
          ),
          IconButton(
            onPressed: () {
              _showSignOutDialog(context);
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        bloc: bloc,
        listener: (context, state) async {
          if (state is HomeSignOutSuccessState) {
            AutoRouter.of(context).push(LoginRoute());
          }
          if (state is HomeProductsErrorState) {
            AutoRouter.of(context).push(ErrorRoute(exception: state.exception));
          }
        },
        builder: (context, state) {
          if (state is HomeProductsLoadedState) {
            return RefreshIndicator(
              onRefresh: () async {
                final completer = Completer();
                bloc.add(GetHomeProductsEvent(true, completer));
                return completer.future;
              },
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: ListView.separated(
                  itemCount: state.products.length,
                  itemBuilder: (BuildContext context, int index) {
                    final product = state.products[index];
                    return HomeProductTile(product: product);
                  },
                  separatorBuilder: (BuildContext context, int index) =>
                      const Divider(),
                ),
              ),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Future<void> _showSignOutDialog(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Выход'),
        content: const Text('Вы действительно хотите выйти?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Нет'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Да'),
          ),
        ],
      ),
    );

    if (result == true) {
      bloc.add(SignOutEvent());
    }
  }
}
