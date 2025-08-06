import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'view.dart';

part 'states.dart';

class NavBarCubit extends Cubit<NavBarStates> {
  NavBarCubit() : super(NavBarInit());

  static NavBarCubit of(BuildContext context) => BlocProvider.of(context);

  NavBarViews currentView = NavBarViews.home;

  void changeView(NavBarViews view) {
    currentView = view;
    _emit(NavBarInit());
  }

  void _emit(NavBarStates state) {
    if (!isClosed) {
      emit(state);
    }
  }
}
