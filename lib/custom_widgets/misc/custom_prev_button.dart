import 'package:flutter/material.dart';

class CustomPrevButton extends StatelessWidget {
  const CustomPrevButton({Key? key, required this.onPressed, required this.title, this.width})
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
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          12.0,
        ),
        color: const Color(
          0xFFBDBDBD,
        ),
      ),
      width: adjustWidth(width) * 0.45,
      height: adjustHeight(height) * 0.060,
      child: InkWell(
        onTap: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: double.infinity,
              width: adjustWidth(width) * 0.13,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(
                  12,
                ),
              ),
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: adjustWidth(width) / 14,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: adjustWidth(width) / 20,
                letterSpacing: 0.5,
              ),
            ),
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
