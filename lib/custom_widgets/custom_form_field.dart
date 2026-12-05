import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../base/app_colors.dart';
import '../responsive_ui/responsive_ui.dart';

class KFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final validator;
  final Icon? prefix;
  final Widget? suffix;
  final VoidCallback? onTap;
  final Function(String)? onChange;
  final TextInputType? inputType;
  final int? minLines;
  final int? maxLines;
  final bool readOnly;
  final bool enable;
  final bool inputEnabled;
  final TextAlignVertical? alignVertical;
  final isCloseButton;
  final Function? onClosePressed;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final FocusNode? focusNode;
  final TextAlign textAlign;
  final BoxConstraints? suffixIconConstraints;
  final TextStyle? style;
  const KFormField(
      {Key? key,
      this.controller,
      this.inputFormatters,
      this.maxLength,
      this.label,
      this.validator,
      this.prefix,
      this.inputEnabled = true,
      this.suffix,
      this.onTap,
      this.inputType,
      this.readOnly = false,
      this.enable = true,
      this.isCloseButton = false,
      this.onClosePressed,
      this.maxLines = 1,
      this.hint,
      this.onChange,
      this.minLines = 1,
      this.focusNode,
      this.suffixIconConstraints,
      this.style,
      this.textAlign = TextAlign.left,
      this.alignVertical = TextAlignVertical.center})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      inputFormatters: inputFormatters,
      controller: controller,
      textAlignVertical: alignVertical,
      onTap: onTap,
      textAlign: textAlign,
      onChanged: onChange,
      minLines: minLines,
      maxLength: maxLength,
      enabled: enable,
      readOnly: readOnly,
      maxLines: maxLines,
      style: style ?? setTitleStyle(context),
      keyboardType: inputType ?? TextInputType.text,
      focusNode: focusNode,
      decoration: InputDecoration(
          enabled: inputEnabled,
          alignLabelWithHint: true,
          labelText: label,
          labelStyle: setTitleStyle(context),
          hintText: hint,
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(
              12.0,
            ),
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.grey,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(
              12.0,
            ),
          ),
          errorStyle: setErrorTextStyle(context),
          prefixIcon: prefix,
          errorMaxLines: 5,
          suffixIcon: suffix != null
              ? InkWell(
                  onTap: () {
                    if (isCloseButton && onClosePressed != null) {
                      onClosePressed!();
                    }
                  },
                  child: suffix,
                )
              : null,
          suffixIconConstraints: suffixIconConstraints ??
              BoxConstraints(
                minWidth: MediaQuery.of(context).size.width / 12,
              )),
      validator: validator,
    );
  }
}
