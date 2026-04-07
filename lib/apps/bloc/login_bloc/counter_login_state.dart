

class CounterLoginState {
  final int? countIndex;
  final bool? rememberMe;
  final bool? isLoadingLogin;
  final bool? isVisibilityPasssword;
  CounterLoginState({this.countIndex = 0,this.rememberMe=false,this.isLoadingLogin=false,this.isVisibilityPasssword=true});
  CounterLoginState copyWith(
      {int? countIndex,bool? rememberMe,bool? isLoadingLogin,bool? isVisibilityPasssword}) {
    return CounterLoginState(
      isLoadingLogin: isLoadingLogin ?? this.isLoadingLogin,
      countIndex: countIndex ?? this.countIndex,
      isVisibilityPasssword: isVisibilityPasssword ?? this.isVisibilityPasssword,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }
}

class IntitialLoginState extends CounterLoginState {
  IntitialLoginState({super.countIndex});
}
