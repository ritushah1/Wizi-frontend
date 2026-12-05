import 'package:flutter/material.dart';
import '../base/app_colors.dart';
import '../responsive_ui/responsive_ui.dart';

class KElevatedBtn extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? btnText;
  final Color? backgroundColor;
  const KElevatedBtn({super.key, this.onPressed, this.btnText, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
          backgroundColor: backgroundColor ?? AppColors.primaryBtnColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
        child: Text(
          btnText ?? '',
          style: setTitleStylee(context),
        ));
  }
}
