import 'package:flutter/material.dart';
import '../../base/app_colors.dart';
import '../../responsive_ui/responsive_ui.dart';

class HomeTitle extends StatelessWidget {
  final String title, icon;

  const HomeTitle({Key? key, required this.title, required this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Container(
      margin: const EdgeInsets.fromLTRB(0.0, 12.0, 12.0, 12.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        border: Border.all(
          color: AppColors.primaryColor,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(
              0.3,
            ),
            spreadRadius: 2,
            blurRadius: 2,
            offset: const Offset(
              1,
              0.5,
            ),
          ),
        ],
        color: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            icon,
            height: responsiveUi().IncreaseHeight(height) * 0.030,
          ),
          SizedBox(width: 0.020 * responsiveUi().adjustWidth(width)),
          Text(
            title,
            style: setMenuTextStyle(context),
          ),
        ],
      ),
    );
  }
}
