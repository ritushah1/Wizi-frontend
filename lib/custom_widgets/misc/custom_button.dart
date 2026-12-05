import 'package:flutter/material.dart';

import '../../base/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({Key? key, required this.onPressed, required this.title, this.width})
      : super(key: key);
  final VoidCallback onPressed;
  final String title;
  final double? width;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Container(
      margin: EdgeInsets.symmetric(
        vertical: adjustHeight(height) * 0.01,

        // MediaQuery.of(context).size.height * 0.01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          12.0,
        ),
        color: AppColors.primaryColor,
      ),
      width: adjustWidth(width) * 0.45,
      height: adjustHeight(height) * 0.060,
      child: InkWell(
        onTap: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: adjustWidth(width) / 20,
                letterSpacing: 0.5,
              ),
            ),
            Container(
              height: double.infinity,
              width: adjustWidth(width) * 0.13,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(
                  12,
                ),
              ),
              child: Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: adjustWidth(width) / 14,
              ),
            )
          ],
        ),
      ),
    );
  }

  double adjustWidth(double width) {
    if (width >= 600) {
      return width *= 0.7;
    } else {
      return width;
    }
  }

  double adjustHeight(double height) {
    if (height >= 900) {
      return height *= 1;
    } else {
      return height;
    }
  }
}
