import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import '../../base/constants.dart';

class EmptyWidget extends StatelessWidget {
  final String? image;
  final String msg;

  const EmptyWidget({Key? key, this.image, required this.msg})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Visibility(
            visible: image != null,
            child: Image.asset(
              image != null ? '$image' : AppColors.assetLoginImg,
              height: MediaQuery.of(context).size.height * 0.12,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            '$msg',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width >= 600 ? 26 : 16,
            ),
          ),
        ],
      ),
    );
  }
}
