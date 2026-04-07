import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teleanjar/apps/bloc/home_bloc/counter_home_state.dart';
import 'package:teleanjar/apps/commons/providers/home_provider.dart';

class CounterHomeBloc extends Cubit<CounterHomeState> {
  CounterHomeBloc() : super(IntitialHomeState()) {
    setData();
  }
  HomeProvider provider =  HomeProvider();
  void setData() async {
    emit(state.copyWith(isLoading: true));
    final listProduct= await provider.getProduct();
    emit(state.copyWith(listProduct:listProduct?.data));
    emit(state.copyWith(isLoading: false));
  }
}
