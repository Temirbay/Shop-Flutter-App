import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/core/base_state.dart';
import 'package:shop_flutter_app/presentation/home/bloc/home_bloc.dart';
import 'package:shop_flutter_app/domain/product/products_domain_export.dart';
import 'package:shop_flutter_app/routes/app_routes.gr.dart';

import 'home_product_tile.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeBloc bloc = HomeBloc(GetIt.I<ProductsRepository>());

  @override
  void initState() {
    super.initState();
    bloc.add(GetHomeProductsEvent(true, null));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, BaseState>(
      bloc: bloc,
      listener: (context, state) {
        if (state is BaseErrorState) {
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
    );
  }
}
