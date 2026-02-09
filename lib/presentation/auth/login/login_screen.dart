import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_flutter_app/core/base_state.dart';
import 'package:shop_flutter_app/domain/product/repository/auth_repository.dart';
import 'package:shop_flutter_app/routes/app_routes.gr.dart';

import 'bloc/login_bloc.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key, this.onResult}) : super(key: key);

  final void Function(bool didLogin)? onResult;

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginBloc bloc = LoginBloc(GetIt.I<AuthRepository>());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginBloc, BaseState>(
        bloc: bloc,
        listener: (context, state) {
          if (state is SignInSuccessState) {
            AutoRouter.of(context).push(HomeRoute());
            widget.onResult?.call(true);
          }
          if (state is BaseErrorState) {
            AutoRouter.of(context).push(ErrorRoute(exception: state.exception));
          }
        },
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(hintText: "Enter username"),
                ),
                TextField(
                  controller: passwordController,
                  decoration: InputDecoration(hintText: "Enter password"),
                ),
                TextButton(
                  onPressed: () {
                    AutoRouter.of(context).push(RegisterRoute());
                  },
                  child: const Text("Doesn't have an account?"),
                ),
                ElevatedButton(
                  onPressed: () {
                    bloc.add(
                      SignInEvent(
                        email: emailController.text,
                        password: passwordController.text,
                      ),
                    );
                  },
                  child: const Text("Login"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
