import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:teleanjar/apps/bloc/dashboard_bloc/counter_dashboard_state.dart';
import 'package:teleanjar/apps/screens/home/home_screen.dart';
import 'package:teleanjar/apps/screens/splash_screen/splash_screen.dart';

class CounterDashboardBloc extends Cubit<CounterDashboardState> {
  CounterDashboardBloc() : super(IntitialDashboardState());

  final listScreens = [
    const HomeScreen(),
    Center(child: Text("2")),
    Center(child: Text("3")),
    Center(child: Text("4")),
    Center(child: Text("5")),
  ];

  void setCurrentIndex(int i, BuildContext context) async {
    if (i == 4) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      await pref.setInt('navigate', 0);
      emit(state.copyWith(countIndex: 0));
      Navigator.pushAndRemoveUntil(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (_) => SplashScreen()),
        (route) => false,
      );
    } else {
      emit(state.copyWith(countIndex: i));
    }
  }
}
