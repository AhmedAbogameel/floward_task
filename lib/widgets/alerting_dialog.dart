import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/helpers/app_colors/app_colors.dart';
import 'app_button.dart';
import 'app_dialog.dart';
import 'app_text.dart';

class AlertingDialog extends StatelessWidget {
  const AlertingDialog({
    super.key,
    required this.alertTitle,
    required this.confirmTitle,
    required this.warning,
    this.cancelTitle,
  });

  final String alertTitle;
  final String confirmTitle;
  final String? cancelTitle;
  final bool warning;

  static Future<bool> show({
    required String alertTitle,
    required String confirmTitle,
    String? cancelTitle,
    bool warning = true,
  }) async {
    final result = await AppDialog.show(
      child: AlertingDialog(
        alertTitle: alertTitle,
        confirmTitle: confirmTitle,
        cancelTitle: cancelTitle,
        warning: warning,
      ),
      dismissible: false,
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.width, vertical: 24.height),
      child: Column(
        children: [
          Icon(
            FontAwesomeIcons.triangleExclamation,
            color: warning ? AppColors.error : AppColors.success,
            size: 90.width,
          ),
          SizedBox(height: 24.height),
          AppText(
            title: alertTitle,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
            fontSize: 16.font,
            height: 28.height,
            padding: EdgeInsets.symmetric(horizontal: 20.width),
          ),
          SizedBox(height: 32.height),
          AppButton(
            title: confirmTitle,
            color: warning ? AppColors.error : AppColors.success,
            onTap: () => Navigator.pop(context, true),
          ),
          SizedBox(height: 12.height),
          AppButton.outline(
            title: cancelTitle ?? 'Cancel',
            borderColor: AppColors.black,
            titleColor: AppColors.black,
            onTap: () => Navigator.pop(context, false),
          ),
        ],
      ),
    );
  }
}
