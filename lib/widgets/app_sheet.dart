import 'package:animate_do/animate_do.dart';
import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_colors/app_colors.dart';
import '../core/route_utils/route_utils.dart';
import 'app_text.dart';

class AppSheet extends StatelessWidget {
  const AppSheet({
    super.key,
    required this.child,
    required this.title,
    required this.subtitle,
    this.backgroundColor,
  });

  final Widget child;
  final String? title;
  final String? subtitle;
  final Color? backgroundColor;

  static Future<void> show({
    required Widget child,
    String? title,
    String? subtitle,
    bool isDismissible = true,
    bool enableDrag = true,
    Color? backgroundColor,
  }) async {
    return showModalBottomSheet(
      context: RouteUtils.context,
      backgroundColor: Colors.transparent,
      isDismissible: isDismissible,
      isScrollControlled: true,
      enableDrag: enableDrag,
      builder: (context) {
        return AppSheet(
          title: title,
          subtitle: subtitle,
          backgroundColor: backgroundColor,
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return FadeInUp(
      // curve: Curves.bounceOut,
      duration: Duration(milliseconds: 500),
      child: BottomSheet(
        enableDrag: false,
        backgroundColor: Colors.transparent,
        onClosing: () {},
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.radius)),
        ),
        builder: (context) {
          return Container(
            // margin: EdgeInsets.only(top: Utils.topDevicePadding + 64.height),
            decoration: BoxDecoration(
              color: backgroundColor ?? AppColors.background,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(16.radius),
              ),
            ),
            padding: EdgeInsets.fromLTRB(
              16,
              16.height,
              16,
              mediaQuery.viewInsets.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    height: 4,
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.gray,
                    ),
                  ),
                ),
                SizedBox(height: 16.height),
                if (title != null) ...[
                  AppText(
                    title: title!,
                    fontSize: 16.font,
                    fontWeight: FontWeight.w700,
                    padding: EdgeInsets.only(top: 12),
                  ),
                ],
                if (subtitle != null) ...[
                  if (title != null) SizedBox(height: 12),
                  AppText(
                    title: subtitle!,
                    fontSize: 12.font,
                    color: AppColors.textDark,
                  ),
                ],
                // SizedBox(height: 24.height),
                child,
                SizedBox(height: mediaQuery.padding.bottom),
              ],
            ),
          );
        },
      ),
    );
  }
}
