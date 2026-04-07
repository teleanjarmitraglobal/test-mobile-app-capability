import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:teleanjar/apps/bloc/login_bloc/counter_login_state.dart';
import 'package:teleanjar/apps/screens/dashboard/dashboard_screen.dart';
import 'package:teleanjar/apps/shared/utils/alert.dart';

class CounterLoginBloc extends Cubit<CounterLoginState> {
  CounterLoginBloc() : super(IntitialLoginState()) {
    setDataRememberMe();
  }
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  void isRememberMe(bool rememberMe) async {
    emit(state.copyWith(rememberMe: !state.rememberMe!));
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("rememberMe", !state.rememberMe!);
  }

  void setDataRememberMe() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final remember = prefs.getBool("rememberMe") ?? false;

    emit(state.copyWith(rememberMe: remember));

    if (remember) {
      usernameController.text = prefs.getString("username") ?? "";
      passwordController.text = prefs.getString("password") ?? "";
    }
  }

  void isVisibilityPasssword() {
    emit(state.copyWith(isVisibilityPasssword: !state.isVisibilityPasssword!));
  }

  void login(BuildContext context) async {
    emit(state.copyWith(isLoadingLogin: true));
    await Future.delayed(const Duration(seconds: 3));
    if (usernameController.text == "kendykatias@gmail.com" &&
        passwordController.text == "kendyganteng123") {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setInt('navigate', 1);
      await prefs.setBool("rememberMe", state.rememberMe!);
      await prefs.setString('username', usernameController.text);
      await prefs.setString('password', passwordController.text);

      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen()),
      );
    } else {
      // ignore: use_build_context_synchronously
      toastNotificationRed(context, "Akun Salah");
      emit(state.copyWith(isLoadingLogin: false));
    }
    emit(state.copyWith(isLoadingLogin: false));
  }
}
