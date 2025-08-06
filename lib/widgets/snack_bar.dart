import 'package:floward_task/core/helpers/app_colors/app_colors.dart';
import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:flutter/material.dart';

import '../core/route_utils/route_utils.dart';
import 'app_text.dart';

void showSnackBar(
  String message, {
  duration = 5,
  SnackBarType type = SnackBarType.success,
  SnackBarAction? action,
}) {
  if (message.trim().isEmpty) {
    return;
  }
  ScaffoldMessenger.of(RouteUtils.context).clearSnackBars();
  ScaffoldMessenger.of(RouteUtils.context).showSnackBar(
    SnackBar(
      backgroundColor: type.color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.radius),
      ),
      elevation: 0.0,
      content: Row(
        children: [
          // Image.asset(
          //   Utils.getAssetPNGPath(type.image),
          //   width: 24.width,
          //   height: 24.width,
          // ),
          // SizedBox(width: 12.width),
          Expanded(
            child: AppText(
              title: message,
              color: AppColors.white,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
      action: action ?? SnackBarAction(label: '', onPressed: () {}),
      duration: Duration(seconds: duration),
    ),
  );
}

enum SnackBarType { success, error, feedback, warning }

extension SnackBarTypeExtension on SnackBarType {
  Color get color {
    switch (this) {
      case SnackBarType.warning:
        return AppColors.warning;
      case SnackBarType.success:
        return AppColors.success;
      case SnackBarType.error:
        return AppColors.error;
      case SnackBarType.feedback:
        return AppColors.info;
    }
  }
}
