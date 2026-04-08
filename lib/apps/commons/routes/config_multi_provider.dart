
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:teleanjar/apps/bloc/dashboard_bloc/counter_dashboard_bloc.dart';
import 'package:provider/single_child_widget.dart';
import 'package:teleanjar/apps/bloc/detail_product_bloc/counter_detail_product_bloc.dart';
import 'package:teleanjar/apps/bloc/home_bloc/counter_home_bloc.dart';
import 'package:teleanjar/apps/bloc/login_bloc/counter_login_bloc.dart';
List<SingleChildWidget> get listMultiProviders => [
  BlocProvider<CounterDashboardBloc>(create: (_) => CounterDashboardBloc()),
  BlocProvider<CounterHomeBloc>(create: (BuildContext context) => CounterHomeBloc(context)),
  BlocProvider<CounterDetailProductBloc>(create: (_) => CounterDetailProductBloc()),
  BlocProvider<CounterLoginBloc>(create: (_) => CounterLoginBloc()),
];