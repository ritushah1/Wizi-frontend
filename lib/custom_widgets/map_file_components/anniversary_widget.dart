import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/misc/custom_home_title.dart';
import 'package:hrms/models/WorkAnniversaryModel.dart' as we;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class AnniversaryWidget extends StatelessWidget {
  final List<we.Data> workAnniversaryList;
  final UiState anniversaryState;
  final VoidCallback onViewAllPressed;
  final Function(we.Data) onAnniversaryTap;
  final double width;
  final double height;

  const AnniversaryWidget({
    super.key,
    required this.workAnniversaryList,
    required this.anniversaryState,
    required this.onViewAllPressed,
    required this.onAnniversaryTap,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: (anniversaryState == UiState.empty ||
              anniversaryState == UiState.initializing ||
              (anniversaryState == UiState.loading && workAnniversaryList.isEmpty))
          ? 0
          : MediaQuery.of(context).size.height >= 1000
              ? MediaQuery.of(context).size.height * 0.200
              : MediaQuery.of(context).size.width * 0.304,
      child: _buildAnniversaryContent(),
    );
  }

  Widget _buildAnniversaryContent() {
    if (anniversaryState == UiState.loading && workAnniversaryList.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      itemCount: workAnniversaryList.length,
      itemBuilder: (BuildContext context, int index) {
        return _buildAnniversaryCard(context, index);
      },
    );
  }

  Widget _buildAnniversaryCard(BuildContext context, int index) {
    final anniversaryData = workAnniversaryList[index];

    return GestureDetector(
      onTap: () => onAnniversaryTap(anniversaryData),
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
                  // Anniversary Icon
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.01,
                        right: MediaQuery.of(context).size.width * 0.02,
                        bottom: MediaQuery.of(context).size.width * 0.02,
                      ),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: Image.asset(
                          'assets/images/work.png',
                        ),
                      ),
                    ),
                  ),

                  // Name and Date
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: RichText(
                        text: TextSpan(
                          text: "${anniversaryData.displayName}\n",
                          style: _getAnniversaryNameStyle(context),
                          children: [
                            TextSpan(
                              text: DateFormat("dd-MMM").format(
                                DateTime.parse("${anniversaryData.employeeJoiningDetailsJoiningDate}"),
                              ),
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
              child: _buildProfileImage(context, anniversaryData),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context, we.Data anniversaryData) {
    final photo = anniversaryData.photo;

    if (photo == null || photo.isEmpty || photo == 'null') {
      return UserImageAlt(
        anniversaryData.displayName.toString(),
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

  TextStyle _getAnniversaryNameStyle(BuildContext context) {
    return TextStyle(
      color: Colors.black,
      fontSize: responsiveUi().IncreaseWidth(width) * 0.030,
      fontFamily: 'NunitoSans',
      fontWeight: FontWeight.w600,
    );
  }
}
