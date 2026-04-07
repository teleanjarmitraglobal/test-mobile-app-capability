import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teleanjar/apps/bloc/detail_product_bloc/counter_detail_product_state.dart';
import 'package:teleanjar/apps/commons/models/product_model.dart';
import 'package:teleanjar/apps/commons/providers/home_provider.dart';

class CounterDetailProductBloc extends Cubit<CounterDetailProductState> {
  CounterDetailProductBloc() : super(IntitialDetailProductState());

  Future<Uint8List?> getImageWithHeader(FileClass file) async {
    HomeProvider provider = HomeProvider();
    return await provider.getImageWithHeader(file);
  }
}
