import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/core/base_state.dart';
import 'package:shop_flutter_app/presentation/cart/cart_screen.dart';
import 'package:shop_flutter_app/presentation/main/bloc/main_bloc.dart';
import 'package:shop_flutter_app/presentation/main/bloc/main_event.dart';
import 'package:shop_flutter_app/presentation/main/bloc/main_state.dart';
import 'package:shop_flutter_app/presentation/profile/profile_screen.dart';
import 'package:shop_flutter_app/presentation/home/home_screen.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../../domain/product/repository/auth_repository.dart';
import '../../routes/app_routes.gr.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final MainBloc bloc = MainBloc(GetIt.I<AuthRepository>());

  int _currentIndex = 0;

  final List<Widget> _pages = [
    Center(child: HomeScreen()),
    Center(child: CartScreen()),
    Center(child: ProfileScreen()),
  ];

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
      body: BlocConsumer<MainBloc, BaseState>(
        bloc: bloc,
        listener: (context, state) async {
          if (state is SignOutSuccessState) {
            AutoRouter.of(context).push(LoginRoute());
          }
          if (state is BaseErrorState) {
            AutoRouter.of(context).push(ErrorRoute(exception: state.exception));
          }
        },
        builder: (context, state) {
          return _pages[_currentIndex];
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Корзина',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Профиль'),
        ],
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
