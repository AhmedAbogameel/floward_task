import 'package:floward_task/core/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/helpers/app_colors/app_colors.dart';
import 'core/route_utils/route_utils.dart';
import 'features/splash/view.dart';
import 'widgets/app_scaffold_config.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<StatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.primary,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.primary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: ScreenUtilInit(
        designSize:
            context.isMobile ? const Size(375, 812) : const Size(744, 1133),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(
          title: "",
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primaryColorLight: AppColors.primary,
            hoverColor: Colors.transparent,
            useMaterial3: false,
            scaffoldBackgroundColor: AppColors.background,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            focusColor: Colors.transparent,
            primaryColor: AppColors.primary,
            dividerColor: AppColors.border,
            dividerTheme: DividerThemeData(thickness: 1),
          ),
          onGenerateRoute: onGenerateRoute,
          navigatorKey: navigatorKey,
          home: SplashView(),
          builder: (_, child) => AppScaffoldConfig(child: child!),
        ),
      ),
    );
  }
}
