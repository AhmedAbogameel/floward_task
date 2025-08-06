import 'package:floward_task/features/home/cubit.dart';
import 'package:floward_task/features/nav_bar/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/helpers/app_colors/app_colors.dart';
import '../home/view.dart';
import '../profile/view.dart';

enum NavBarViews {
  home,
  profile,
}

class NavBarView extends StatelessWidget {
  const NavBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => NavBarCubit(),
        ),
        BlocProvider(
          create: (context) => HomeCubit()..init(),
        ),
      ],
      child: BlocBuilder<NavBarCubit, NavBarStates>(
        builder: (context, state) {
          final cubit = NavBarCubit.of(context);
          final currentView = cubit.currentView;
          return Scaffold(
            body: [
              HomeView(),
              ProfileView(),
            ][currentView.index],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: currentView.index,
              selectedItemColor: AppColors.primary,
              onTap: (value) => cubit.changeView(NavBarViews.values[value]),
              items: [
                _barItem(
                  icon: FontAwesomeIcons.house,
                ),
                _barItem(
                  icon: FontAwesomeIcons.solidUser,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  BottomNavigationBarItem _barItem({required IconData icon}) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      label: '',
    );
  }
}
