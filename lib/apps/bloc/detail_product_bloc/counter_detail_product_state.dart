

import 'package:teleanjar/apps/commons/models/product_model.dart';

class CounterDetailProductState {
  final int? countIndex;
  final bool? isLoading;
 final ProductData? dataProduct;
  CounterDetailProductState({this.countIndex = 0,this.dataProduct,this.isLoading});
  CounterDetailProductState copyWith(
      {int? countIndex,ProductData? dataProduct,bool? isLoading}) {
    return CounterDetailProductState(
      countIndex: countIndex ?? this.countIndex,
      isLoading: isLoading ?? this.isLoading,
      dataProduct: dataProduct ?? this.dataProduct,
    );
  }
}

class IntitialDetailProductState extends CounterDetailProductState {
  IntitialDetailProductState({super.countIndex});
}
