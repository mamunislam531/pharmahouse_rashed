import 'package:pharmahouse/utils/app_colors.dart';
import 'package:pharmahouse/view/widgets/common_text_field.dart';
import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CommonField extends StatelessWidget {
  const CommonField({
    super.key,
    required this.text,
    required this.hintText,
    this.validator,
    this.controller,
    this.onChanged,
    this.textInputAction,
    this.readOnly,
    this.keyboardType,
    this.validatorIcon,
    this.minLines,
    this.inputFormatters,
    this.prefixIcon,
    this.validatorFunction,
    this.focusNode,
    this.suffixIcon,
    this.obscureText,
    this.isBorder,
    this.isFilled,
    this.labelText,
    this.maxLength,
    this.maxLines,
    this.borderRadius,
    this.textWeight,
    this.textSize,
    this.textColor,
  });
  final String text;
  final String hintText;
  final String? validator;
  final TextEditingController? controller;
  final void Function(String?)? onChanged;
  final TextInputAction? textInputAction;
  final bool? readOnly;
  final bool? validatorIcon;
  final TextInputType? keyboardType;
  final int? minLines;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final String? Function(String?)? validatorFunction;
  final FocusNode? focusNode;

  final Widget? suffixIcon;

  final bool? obscureText;

  final bool? isBorder;
  final bool? isFilled;
  final String? labelText;
  final int? maxLength;
  final int? maxLines;

  final double? borderRadius;
  final FontWeight? textWeight;
  final double? textSize;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomTextWidget(
              text: text,
              fontWeight: textWeight ?? FontWeight.w400,
              fontSize: textSize ?? 16,
              fontColor: textColor ?? Theme.of(context).textTheme.headlineMedium?.color,
            ),
            validatorIcon == true
                ? const CustomTextWidget(
                    text: "*",
                    fontColor: AppColors.errorColor,
                    fontSize: 16,
                  )
                : Container(),
          ],
        ),
        const SizedBox(height: 8),
        CustomTextField(
          focusNode: focusNode,
          minLines: minLines ?? 1,
          prefixIcon: prefixIcon,
          inputFormatters: inputFormatters,
          keyboardType: keyboardType ?? TextInputType.text,
          onChanged: onChanged,
          controller: controller,
          readOnly: readOnly ?? false,
          textInputAction: textInputAction ?? TextInputAction.next,
          hintText: hintText,
          suffixIcon: suffixIcon,
          obscureText: obscureText ?? false,
          isBorder: isBorder ?? false,
          isFilled: isFilled ?? false,
          labelText: labelText,
          maxLength: maxLength,
          maxLines: maxLines,
          borderRadius: borderRadius,
          validator: validatorFunction ??
              (value) {
                if (value == null || value.isEmpty) {
                  return validator;
                }
                return null;
              },
        ),
      ],
    );
  }
}
