import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:screen_layout/screen_layout.dart';

class FormInputFieldContainer extends AppWidgetState {
  final String? hintText;
  final String? labelText;
  final bool validator;
  final String? validationText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final EdgeInsetsGeometry? padding;
  final TextInputAction textInputAction;
  final Function(String)? onFieldSubmitted;
  final FocusNode? focusNode;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool filled;
  final bool autoCorrect;
  final int? maxLines;
  final bool expands;
  final Color borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final bool obscureText;
  final bool underlineBorder;
  final TextStyle? textStyle;
  final TextStyle? labelTextStyle;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final TextAlign? textAlign;
  final TextAlignVertical? textAlignVertical;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? contentPadding;
  final bool enabled;
  final Color? cursorColor;
  final List<TextInputFormatter> inputFormatters;

  const FormInputFieldContainer({super.key,
    this.hintText,
    this.validator = false,
    this.validationText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.padding,
    this.prefixIcon,
    this.suffixIcon,
    this.filled = true,
    this.autoCorrect = true,
    this.textInputAction = TextInputAction.done,
    this.focusNode,
    this.onFieldSubmitted,
    this.maxLines = 1,
    this.expands = false,
    this.borderColor = ThemeColor.blue2FColor,
    this.borderWidth,
    this.borderRadius,
    this.underlineBorder = true,
    this.obscureText = false,
    this.textStyle,
    this.labelTextStyle,
    this.floatingLabelBehavior,
    this.labelText,
    this.textAlign = TextAlign.left,
    this.textAlignVertical = TextAlignVertical.center,
    this.backgroundColor,
    this.contentPadding,
    this.enabled = true,
    this.cursorColor = ThemeColor.whiteColor,
    this.inputFormatters = const [],
  });

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    InputBorder border = underlineBorder
        ? UnderlineInputBorder(
            borderSide: BorderSide(
                color: borderColor,
                width: borderWidth != null
                    ? borderWidth!
                    : isMobile
                        ? 1
                        : 2),
            borderRadius: BorderRadius.circular(
              borderRadius != null
                  ? borderRadius!
                  : isMobile
                      ? 5.0
                      : 8.0,
            ),
          )
        : OutlineInputBorder(
            borderSide: BorderSide(
                color: borderColor,
                width: borderWidth != null
                    ? borderWidth!
                    : isMobile
                        ? 4
                        : 6),
            borderRadius: BorderRadius.circular(
              borderRadius != null
                  ? borderRadius!
                  : isMobile
                      ? 10.0
                      : 17.0,
            ),
          );
    return TextFormField(
      keyboardType: keyboardType,
      controller: controller,
      
      autocorrect: autoCorrect,
      textInputAction: textInputAction,
      focusNode: focusNode,
      showCursor: true,
      onFieldSubmitted: onFieldSubmitted,
      maxLines: maxLines,
      expands: expands,
      enabled: enabled,
      inputFormatters: inputFormatters,
      cursorColor: cursorColor,
      obscureText: obscureText,
      style: textStyle ??
          ThemeStyle.subheadingStyle.copyWith(
            color: ThemeColor.whiteColor,
            fontWeight: FontWeight.w500,
          ),
      textAlign: TextAlign.left,
      textAlignVertical: textAlignVertical,
      // decoration: buildInputDecoration(border),
      decoration: buildInputDecoration(border),
      validator: (str) => validator ? validationText : null,
    );
  }

  InputDecoration buildInputDecoration(InputBorder border) {
    return InputDecoration(
      fillColor: Colors.transparent,
      
      isDense: false,
      contentPadding: contentPadding ??
          EdgeInsets.symmetric(
            horizontal: ScreenHelpers.isMobile ? 25.0 : 30,
            vertical: ScreenHelpers.isMobile ? 5.0 : 10,
            // vertical: 1.h,
          ),
          
      labelStyle: labelTextStyle ?? ThemeStyle.subheadingStyle
              .copyWith(color: const Color(0xff686cbf), fontWeight: FontWeight.w500),
      labelText: labelText ?? hintText,
      alignLabelWithHint: true,
      enabledBorder: border,
      filled: filled,
      focusedBorder: border,
      disabledBorder: border,
      floatingLabelBehavior: floatingLabelBehavior ?? FloatingLabelBehavior.auto,
      border: border,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      floatingLabelStyle: const TextStyle(color: Colors.white),
    );
  }
}
