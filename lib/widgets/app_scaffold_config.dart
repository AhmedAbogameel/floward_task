import 'dart:io';

import 'package:floward_task/core/helpers/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class AppScaffoldConfig extends StatelessWidget {
  const AppScaffoldConfig({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: Platform.isIOS ? 0 : 16),
      child: GestureDetector(
        onTap: FocusManager.instance.primaryFocus?.unfocus,
        child: ScrollConfiguration(
          behavior: AppScrollBehavior(),
          child: child,
        ),
      ),
    );
  }
}

class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return GlowingOverscrollIndicator(
      axisDirection: details.direction,
      color: AppColors.primary,
      showLeading: false,
      showTrailing: false,
      child: child,
    );
  }
}
