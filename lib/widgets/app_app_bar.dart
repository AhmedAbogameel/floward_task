import 'dart:io';

import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:floward_task/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/helpers/app_colors/app_colors.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    this.title,
    this.onTitleTapped,
    this.actions,
    this.titleColor,
    this.backgroundColor,
    this.centerTitle = true,
  });

  final String? title;
  final bool centerTitle;
  final VoidCallback? onTitleTapped;
  final List<Widget>? actions;
  final Color? titleColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0.0,
      backgroundColor: backgroundColor ?? AppColors.secondary,
      systemOverlayStyle: Platform.isIOS
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      iconTheme: IconThemeData(color: titleColor ?? AppColors.white),
      centerTitle: centerTitle,
      title: AppText(
        title: title ?? '',
        fontSize: 16.font,
        color: titleColor ?? AppColors.accent,
        onTap: onTitleTapped,
        fontWeight: FontWeight.w700,
      ),
      titleSpacing: 8.width,
      actions: actions,
    );
  }

  @override
  Size get preferredSize {
    final size = AppBar().preferredSize;
    return Size(size.width, size.height);
  }
}
