import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/misc/custom_home_title.dart';
import 'package:hrms/models/NewBirthdayModel.dart' as te;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class BirthdayWidget extends StatelessWidget {
  final List<te.Data> dataList;
  final UiState birthdayState;
  final VoidCallback onViewAllPressed;
  final Function(te.Data) onBirthdayTap;
  final double width;
  final double height;

  const BirthdayWidget({
    super.key,
    required this.dataList,
    required this.birthdayState,
    required this.onViewAllPressed,
    required this.onBirthdayTap,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: (birthdayState == UiState.empty ||
              birthdayState == UiState.initializing ||
              (birthdayState == UiState.loading && dataList.isEmpty))
          ? 0
          : MediaQuery.of(context).size.height >= 1000
              ? MediaQuery.of(context).size.height * 0.200
              : MediaQuery.of(context).size.width * 0.304,
      child: _buildBirthdayContent(),
    );
  }

  Widget _buildBirthdayContent() {
    if (birthdayState == UiState.loading && dataList.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: dataList.length,
      itemBuilder: (BuildContext context, int index) {
        return _buildBirthdayCard(context, index);
      },
    );
  }

  Widget _buildBirthdayCard(BuildContext context, int index) {
    final birthdayData = dataList[index];

    return GestureDetector(
      onTap: () => onBirthdayTap(birthdayData),
      child: Stack(
        children: [
          // Card Background
          Container(
            width: responsiveUi().IncreaseWidth(width) * 0.35,
            margin: EdgeInsets.fromLTRB(
              responsiveUi().IncreaseWidth(width) * 0.025,
              responsiveUi().IncreaseWidth(width) * 0.055,
              responsiveUi().IncreaseWidth(width) * 0.01,
              responsiveUi().IncreaseWidth(width) * 0.01,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                stops: [0.05, 0.02],
                colors: [AppColors.primaryColor, Colors.white],
              ),
              color: Colors.white,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2.0,
                  offset: Offset(4.0, 0.0),
                ),
              ],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.04,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Birthday Icon
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.01,
                        right: MediaQuery.of(context).size.width * 0.03,
                        bottom: MediaQuery.of(context).size.width * 0.02,
                      ),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: Image.asset(
                          'assets/images/Group 375.png',
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),

                  // Name and Date
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      child: RichText(
                        text: TextSpan(
                          text: "${birthdayData.displayName}\n",
                          style: _getBirthdayNameStyle(context),
                          children: [
                            TextSpan(
                              text: DateFormat("dd-MMM")
                                  .format(DateTime.parse("${birthdayData.employeeJoiningDetailsDob}")),
                              style: TextStyle(
                                color: Colors.black45,
                                fontSize: responsiveUi().IncreaseWidth(width) * 0.025,
                                fontFamily: 'NunitoSans',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Profile Image
          Container(
            margin: EdgeInsets.only(
              left: MediaQuery.of(context).size.width * 0.09,
              top: MediaQuery.of(context).size.width * 0.01,
            ),
            width: 0.1 * responsiveUi().IncreaseWidth(width),
            height: 0.1 * responsiveUi().IncreaseWidth(width),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Center(
              child: _buildProfileImage(context, birthdayData),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context, te.Data birthdayData) {
    final photo = birthdayData.photo;

    if (photo == null || photo.isEmpty || photo == 'null') {
      return UserImageAlt(
        birthdayData.displayName.toString(),
        MediaQuery.of(context).size.width * 0.05,
      );
    } else {
      return CircleAvatar(
        radius: 0.05 * responsiveUi().IncreaseHeight(height),
        backgroundImage: CachedNetworkImageProvider(
          "${AppColors.baseURL}uploads/user/photo/$photo",
        ),
      );
    }
  }

  TextStyle _getBirthdayNameStyle(BuildContext context) {
    return TextStyle(
      color: Colors.black,
      fontSize: responsiveUi().IncreaseWidth(width) * 0.030,
      fontFamily: 'NunitoSans',
      fontWeight: FontWeight.w600,
    );
  }
}
