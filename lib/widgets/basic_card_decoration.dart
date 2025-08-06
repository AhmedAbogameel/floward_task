import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:flutter/material.dart';

import '../core/helpers/app_colors/app_colors.dart';

class BasicCard extends Container {
  BasicCard({
    super.key,
    this.radius,
    this.height,
    this.width,
    this.enableShadow = false,
    this.onTap,
    super.child,
    super.padding,
    super.color,
  });

  final double? radius;
  final double? height;
  final double? width;
  final bool enableShadow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        padding: padding ??
            EdgeInsets.symmetric(vertical: 16.height, horizontal: 16.width),
        decoration: BoxDecoration(
          color: color ?? AppColors.white,
          borderRadius: BorderRadius.circular(radius ?? 12.radius),
          boxShadow: [
            if (enableShadow)
              BoxShadow(
                color: AppColors.secondary.withValues(alpha: 0.24),
                blurRadius: 30,
                spreadRadius: -8,
                offset: Offset(0, -8),
              ),
          ],
        ),
        child: child,
      ),
    );
  }
}
