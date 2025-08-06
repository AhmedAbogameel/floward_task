import 'package:floward_task/core/helpers/app_colors/app_colors.dart';
import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:floward_task/widgets/app_text.dart';
import 'package:flutter/material.dart';

import 'app_loading_indicator.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.title,
    this.color,
    this.titleColor,
    this.onTap,
    this.margin = EdgeInsets.zero,
    this.padding,
    this.height,
    this.titleFontSize,
    this.isLoading = false,
    this.leading,
    this.trailing,
    this.radius,
  });

  final String title;
  final Color? color;
  final Color? titleColor;
  final VoidCallback? onTap;
  final EdgeInsets margin;
  final EdgeInsets? padding;
  final double? height;
  final double? radius;
  final double? titleFontSize;
  final bool isLoading;
  final Widget? leading;
  final Widget? trailing;

  double get _radius => radius ?? 32.radius;

  factory AppButton.outline({
    required String title,
    Color? borderColor,
    Color? titleColor,
    VoidCallback? onTap,
    bool isLoading = false,
    Axis constrainedAxis = Axis.vertical,
    EdgeInsets? padding,
    double? height,
    Widget? leading,
    Widget? trailing,
    Color? fillColor,
    double? titleFontSize,
  }) {
    return _OutlineAppButton(
      title: title,
      onTap: onTap,
      color: borderColor,
      titleColor: titleColor,
      isLoading: isLoading,
      padding: padding,
      height: height,
      leading: leading,
      trailing: trailing,
      titleFontSize: titleFontSize,
      fillColor: fillColor ?? AppColors.white,
    );
  }

  factory AppButton.secondary({
    required String title,
    EdgeInsets margin = EdgeInsets.zero,
    VoidCallback? onTap,
    bool isLoading = false,
    double? height,
    double? width,
  }) {
    return _SecondaryAppButton(
      title: title,
      margin: margin,
      onTap: onTap,
      isLoading: isLoading,
      height: height,
      width: width,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: isLoading
          ? AppLoadingIndicator()
          : InkWell(
              onTap: () {
                if (onTap != null) {
                  onTap!();
                  FocusManager.instance.primaryFocus?.unfocus();
                }
              },
              radius: _radius,
              borderRadius: BorderRadius.circular(_radius),
              child: Container(
                height: height ?? 54.height,
                padding: padding,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(_radius),
                  color: onTap == null
                      ? AppColors.gray
                      : (color ?? AppColors.primary),
                  boxShadow: [
                    if (onTap == null)
                      BoxShadow(color: AppColors.textDark, blurRadius: 1),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (leading != null) ...[
                      leading!,
                      SizedBox(width: 8.width),
                    ],
                    Flexible(
                      child: AppText(
                        title: title,
                        color: onTap == null
                            ? AppColors.textDark
                            : (titleColor ?? AppColors.white),
                        fontSize: titleFontSize ?? 14.font,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (trailing != null) ...[
                      SizedBox(width: 8.width),
                      trailing!,
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}

class _OutlineAppButton extends AppButton {
  final Color fillColor;

  const _OutlineAppButton({
    required super.title,
    super.onTap,
    super.color,
    super.titleColor,
    required super.isLoading,
    super.padding,
    super.height,
    required super.leading,
    required super.trailing,
    required this.fillColor,
    required super.titleFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: isLoading
          ? AppLoadingIndicator()
          : InkWell(
              onTap: () {
                if (onTap != null) {
                  onTap!();
                  FocusManager.instance.primaryFocus?.unfocus();
                }
              },
              radius: _radius,
              borderRadius: BorderRadius.circular(_radius),
              child: Container(
                height: height ?? 54.height,
                alignment: Alignment.center,
                padding: padding,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(_radius),
                  color: fillColor,
                  border: Border.all(
                    color: onTap == null
                        ? AppColors.textDark
                        : (color ?? AppColors.primary),
                    width: 2,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (leading != null) ...[
                      leading!,
                      SizedBox(width: 12.width),
                    ],
                    Flexible(
                      child: AppText(
                        title: title,
                        textAlign: TextAlign.center,
                        color: onTap == null
                            ? AppColors.textDark
                            : (titleColor ?? AppColors.primary),
                        fontSize: titleFontSize ?? 14.font,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (trailing != null) ...[
                      SizedBox(width: 12.width),
                      trailing!,
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}

class _SecondaryAppButton extends AppButton {
  const _SecondaryAppButton({
    required super.title,
    super.onTap,
    super.isLoading,
    super.margin,
    super.height,
    this.width,
  });

  final double? width;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: isLoading
          ? AppLoadingIndicator()
          : InkWell(
              onTap: () {
                if (onTap != null) {
                  onTap!();
                  FocusManager.instance.primaryFocus?.unfocus();
                }
              },
              radius: _radius,
              borderRadius: BorderRadius.circular(_radius),
              child: Container(
                height: height ?? 48.height,
                width: width,
                padding: padding,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(_radius),
                  color: onTap == null ? AppColors.textDark : AppColors.primary,
                  boxShadow: [
                    if (onTap == null)
                      BoxShadow(color: AppColors.textDark, blurRadius: 1),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (leading != null) ...[
                      leading!,
                      SizedBox(width: 8.width),
                    ],
                    Flexible(
                      child: AppText(
                        title: title,
                        color: onTap == null
                            ? AppColors.textDark
                            : AppColors.primary,
                        fontSize: titleFontSize ?? 12.font,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (trailing != null) ...[
                      SizedBox(width: 8.width),
                      trailing!,
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}
