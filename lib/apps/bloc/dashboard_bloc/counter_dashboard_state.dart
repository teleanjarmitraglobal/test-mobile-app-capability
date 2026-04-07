

class CounterDashboardState {
  final int? countIndex;
  CounterDashboardState({this.countIndex = 0});
  CounterDashboardState copyWith(
      {int? countIndex}) {
    return CounterDashboardState(
      countIndex: countIndex ?? this.countIndex,
    );
  }
}

class IntitialDashboardState extends CounterDashboardState {
  IntitialDashboardState({super.countIndex});
}
