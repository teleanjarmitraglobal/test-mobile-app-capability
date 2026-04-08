import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teleanjar/apps/bloc/home_bloc/counter_home_state.dart';
import 'package:teleanjar/apps/commons/providers/home_provider.dart';
import 'package:teleanjar/apps/shared/utils/alert.dart';

class CounterHomeBloc extends Cubit<CounterHomeState> {
  CounterHomeBloc(BuildContext context) : super(IntitialHomeState()) {
    setData(context);
  }
  HomeProvider provider = HomeProvider();
  void setData(BuildContext context) async {
    try {
      emit(state.copyWith(isLoading: true));
      final listProduct = await provider.getProduct();
      emit(state.copyWith(listProduct: listProduct?.data));
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      // ignore: use_build_context_synchronously
      toastNotificationRed(context, "api Error");
    }
  }
}
