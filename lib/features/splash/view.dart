import 'package:animate_do/animate_do.dart';
import 'package:floward_task/core/route_utils/route_utils.dart';
import 'package:floward_task/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import '../nav_bar/view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(
      Duration(seconds: 3),
      () => RouteUtils.navigateAndPopAll(NavBarView()),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeInDown(
          child: Assets.images.logo.image(
            height: 100,
            width: 100,
          ),
        ),
      ),
    );
  }
}
