import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:floward_task/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/helpers/app_colors/app_colors.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.hint,
    this.validator,
    this.textInputAction = TextInputAction.done,
    this.inputType = TextInputType.text,
    this.onTap,
    this.trailing,
    this.leading,
    this.label,
    this.minLines,
    this.maxLength,
    this.maxLines = 1,
    this.borderColor,
    this.fillColor,
    this.onSaved,
    this.onChanged,
    this.controller,
    this.secure = false,
    this.hintColor,
    this.borderRadius,
    this.contentPadding,
    this.inputFormatters,
  });

  final String? hint;
  final String? Function(String? v)? validator;
  final void Function(String v)? onChanged;
  final TextInputAction textInputAction;
  final TextInputType inputType;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Widget? leading;
  final String? label;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final Color? borderColor;
  final Color? fillColor;
  final bool secure;
  final void Function(String? v)? onSaved;
  final TextEditingController? controller;
  final Color? hintColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool secure = false;
  // bool isValidationEnabled = false;
  final focusNode = FocusNode();

  @override
  void initState() {
    secure = widget.secure;
    super.initState();
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.borderColor ?? AppColors.border;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          Padding(
            padding: EdgeInsets.only(bottom: 8.height),
            child: AppText(
              title: widget.label!,
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
              fontSize: 16.font,
            ),
          ),
        InkWell(
          radius: _radius,
          onTap: widget.onTap != null
              ? () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  widget.onTap!();
                }
              : null,
          borderRadius: BorderRadius.circular(_radius),
          child: AbsorbPointer(
            absorbing: widget.onTap != null,
            child: TextFormField(
              maxLength: widget.maxLength,
              focusNode: focusNode,
              controller: widget.controller,
              cursorColor: AppColors.primary,
              cursorHeight: 20.height,
              onChanged: widget.onChanged,
              validator: (v) {
                final result = widget.validator?.call(v);
                // if (focusNode.hasFocus) {
                //   setState(() => isValidationEnabled = result != null);
                // }
                return result;
              },
              textInputAction: widget.textInputAction,
              keyboardType: widget.inputType,
              minLines: widget.minLines,
              maxLines: widget.maxLines,
              onSaved: widget.onSaved,
              inputFormatters: widget.inputFormatters,
              obscureText: secure,
              obscuringCharacter: '*',
              decoration: InputDecoration(
                hintText: widget.hint ?? '',
                fillColor: widget.fillColor ?? AppColors.background,
                filled: true,
                hintStyle: TextStyle(
                  color: widget.hintColor ?? AppColors.textGray,
                  fontSize: 14.font,
                  fontWeight: FontWeight.w400,
                ),
                // errorStyle: TextStyle(
                //   color: isValidationEnabled ? AppColors.error : Colors.transparent,
                //   height: isValidationEnabled ? null : 0.001
                // ),
                suffixIcon: widget.secure || widget.trailing != null
                    ? UnconstrainedBox(
                        child: Builder(
                          builder: (context) {
                            if (widget.secure && widget.trailing == null) {
                              return InkWell(
                                onTap: () => setState(() => secure = !secure),
                                child: Icon(
                                  secure
                                      ? FontAwesomeIcons.eyeSlash
                                      : FontAwesomeIcons.eye,
                                  size: 16.width,
                                  color: AppColors.textGray,
                                ),
                              );
                            } else if (widget.trailing != null) {
                              return widget.trailing!;
                            }
                            return SizedBox.shrink();
                          },
                        ),
                      )
                    : null,
                prefixIcon: widget.leading,
                contentPadding: widget.contentPadding ??
                    EdgeInsets.symmetric(
                      horizontal: 16.width,
                      vertical:
                          (widget.maxLines ?? 1) > 1 ? 16.height : 16.height,
                    ),
                border: _border(borderColor),
                enabledBorder: _border(borderColor),
                focusedBorder: _border(AppColors.primary, width: 1),
                // errorBorder: _border(isValidationEnabled ? AppColors.error : borderColor),
                errorBorder: _border(AppColors.error),
                focusedErrorBorder: _border(AppColors.primary, width: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }

  InputBorder _border(Color color, {double width = 1.25}) {
    return OutlineInputBorder(
      borderRadius: widget.borderRadius ?? BorderRadius.circular(_radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  double get _radius => ((widget.maxLines ?? 1) > 1 ? 12 : 12).radius;
}
