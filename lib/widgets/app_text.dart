import 'package:floward_task/core/helpers/app_colors/app_colors.dart';
import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:flutter/material.dart';

enum AppFontFamily {
  poppins(id: "Poppins"),
  ibmPlexSansArabic(id: "IBMPlexSansArabic");

  const AppFontFamily({required this.id});
  final String id;
}

class AppText extends StatelessWidget {
  final String title;
  final FontWeight fontWeight;
  final Color? color;
  final double? fontSize;
  final TextAlign? textAlign;
  final TextDecoration? decoration;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool? softWrap;
  final double? height;
  final AppFontFamily? fontFamily;
  final EdgeInsetsGeometry padding;
  final void Function()? onTap;

  const AppText({
    super.key,
    required this.title,
    this.color,
    this.fontSize,
    this.textAlign,
    this.decoration,
    this.overflow,
    this.fontWeight = FontWeight.w500,
    this.maxLines,
    this.height,
    this.fontFamily,
    this.softWrap,
    this.padding = EdgeInsets.zero,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fontSize = this.fontSize ?? 14.font;
    return Padding(
      padding: padding,
      child: InkWell(
        onTap: onTap,
        child: Text(
          title,
          key: key,
          textAlign: textAlign ?? TextAlign.start,
          textScaler: TextScaler.linear(1),
          style: TextStyle(
            color: color ?? AppColors.textDark,
            fontSize: fontSize,
            height: height != null ? height! / fontSize : null,
            decoration: decoration ?? TextDecoration.none,
            decorationStyle: TextDecorationStyle.solid,
            decorationThickness: 2,
            decorationColor: color ?? AppColors.textDark,
            fontWeight: fontWeight,
            fontFamily: fontFamily?.id,
            fontFamilyFallback: [
              AppFontFamily.ibmPlexSansArabic.id,
              AppFontFamily.poppins.id,
            ],
          ),
          overflow: overflow,
          maxLines: maxLines,
          softWrap: softWrap,
        ),
      ),
    );
  }
}
