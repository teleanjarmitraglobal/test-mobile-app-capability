

import 'package:teleanjar/apps/commons/models/product_model.dart';

class CounterHomeState {
  final int? countIndex;
  final bool? isLoading;
 final List<ProductData>? listProduct;
  CounterHomeState({this.countIndex = 0,this.listProduct,this.isLoading});
  CounterHomeState copyWith(
      {int? countIndex,List<ProductData>? listProduct,bool? isLoading}) {
    return CounterHomeState(
      countIndex: countIndex ?? this.countIndex,
      isLoading: isLoading ?? this.isLoading,
      listProduct: listProduct ?? this.listProduct,
    );
  }
}

class IntitialHomeState extends CounterHomeState {
  IntitialHomeState({super.countIndex});
}
