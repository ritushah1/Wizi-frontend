import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/misc/custom_home_title.dart';
import 'package:hrms/models/immediate_my_team/immediate_my_team.dart' as Immediate;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class MyTeamWidget extends StatelessWidget {
  final List<Immediate.Child> immediateMyTeam;
  final Immediate.Data? immediateUserData;
  final UiState teamState;
  final VoidCallback onViewAllPressed;
  final Function(int) onTeamMemberTap;
  final Function(int) onCurrentUserTap;
  final double width;
  final double height;

  const MyTeamWidget({
    super.key,
    required this.immediateMyTeam,
    required this.immediateUserData,
    required this.teamState,
    required this.onViewAllPressed,
    required this.onTeamMemberTap,
    required this.onCurrentUserTap,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: teamState == UiState.empty
          ? 0
          : MediaQuery.of(context).size.height >= 1000
              ? MediaQuery.of(context).size.height * 0.200
              : MediaQuery.of(context).size.width * 0.304,
      child: _buildTeamContent(context),
    );
  }

  Widget _buildTeamContent(BuildContext context) {
    if (teamState == UiState.loading || teamState == UiState.initializing) {
      return _buildSkeletonLoader(context);
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Current User Card
          if (immediateUserData?.currentUser != null) _buildCurrentUserCard(context),

          // Team Members List
          ..._buildTeamMembersList(context),
        ],
      ),
    );
  }

  Widget _buildSkeletonLoader(BuildContext context) {
    return Skeletonizer(
      child: Stack(
        children: [
          Container(
            width: responsiveUi().IncreaseWidth(width) * 0.28,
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Align(
                  child: Padding(
                    padding: EdgeInsets.all(
                      responsiveUi().IncreaseWidth(width) * 0.02,
                    ),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "..............\n......................",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: responsiveUi().IncreaseWidth(width) * 0.030,
                          fontFamily: 'NunitoSans',
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
                      child: Center(
                        child: Icon(
                          Icons.circle,
                          size: 0.025 * responsiveUi().IncreaseWidth(width),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: MediaQuery.of(context).size.width * 0.08,
              top: MediaQuery.of(context).size.width * 0.01,
            ),
            width: 0.13 * responsiveUi().IncreaseWidth(width),
            height: 0.04 * responsiveUi().IncreaseHeight(height),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: const Center(child: Icon(Icons.person)),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentUserCard(BuildContext context) {
    return Visibility(
      visible: immediateUserData?.currentUser != null,
      child: InkWell(
        onTap: () => onCurrentUserTap(int.parse(immediateUserData!.currentUser!.userMasterID.toString())),
        child: Stack(
          children: [
            // Card Background
            Container(
              width: responsiveUi().IncreaseWidth(width) * 0.28,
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
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Name Text
                  Align(
                    alignment: Alignment.center,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          Padding(
                            padding: EdgeInsets.all(
                              responsiveUi().IncreaseWidth(width) * 0.02,
                            ),
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                text: immediateUserData?.currentUser?.displayName,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: responsiveUi().IncreaseWidth(width) * 0.030,
                                  fontFamily: 'NunitoSans',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Status Indicator
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _buildCurrentUserStatusIndicator(),
                      ],
                    ),
                  ),
                ],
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
                child: _buildCurrentUserProfileImage(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTeamMembersList(BuildContext context) {
    return List.generate(
      immediateMyTeam.length,
      (index) => _buildTeamMemberCard(context, index),
    );
  }

  Widget _buildTeamMemberCard(BuildContext context, int index) {
    final teamMember = immediateMyTeam[index];
    final userId = teamMember.userMasterID ?? 0;

    return InkWell(
      onTap: () => onTeamMemberTap(userId),
      child: Stack(
        children: [
          // Card Background
          Container(
            width: responsiveUi().IncreaseWidth(width) * 0.28,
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
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Name Text
                Align(
                  alignment: Alignment.center,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Padding(
                          padding: EdgeInsets.all(
                            responsiveUi().IncreaseWidth(width) * 0.02,
                          ),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: teamMember.employee?.displayName ?? '',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: responsiveUi().IncreaseWidth(width) * 0.030,
                                fontFamily: 'NunitoSans',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Status Indicator
                Align(
                  alignment: Alignment.bottomRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildStatusIndicator(index),
                    ],
                  ),
                ),
              ],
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
              child: _buildProfileImage(context, index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentUserStatusIndicator() {
    if (immediateUserData == null || immediateUserData!.currentUser!.attendanceTransactions!.isEmpty) {
      return Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.grey),
        width: 0.025 * responsiveUi().IncreaseWidth(width),
        height: 0.025 * responsiveUi().IncreaseWidth(width),
        alignment: Alignment.bottomRight,
        margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
      );
    } else if (immediateUserData!.currentUser!.attendanceTransactions![0].outDateTime == null) {
      return Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.green),
        width: 0.025 * responsiveUi().IncreaseWidth(width),
        height: 0.025 * responsiveUi().IncreaseWidth(width),
        alignment: Alignment.bottomRight,
        margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
      );
    } else {
      return Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.red),
        width: 0.025 * responsiveUi().IncreaseWidth(width),
        height: 0.025 * responsiveUi().IncreaseWidth(width),
        alignment: Alignment.bottomRight,
        margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
      );
    }
  }

  Widget _buildCurrentUserProfileImage(BuildContext context) {
    final photo = immediateUserData?.currentUser?.photo;

    if (photo == null || photo.isEmpty || photo == 'null') {
      return UserImageAlt(
        immediateUserData?.currentUser?.displayName ?? '',
        MediaQuery.of(context).size.width * 0.05,
      );
    } else {
      return CircleAvatar(
        backgroundColor: Colors.white,
        radius: 0.05 * responsiveUi().IncreaseWidth(width),
        backgroundImage: CachedNetworkImageProvider(
          "${AppColors.baseURL}uploads/user/photo/$photo",
        ),
      );
    }
  }

  Widget _buildStatusIndicator(int index) {
    final transactions = immediateMyTeam[index].employee?.attendanceTransactions ?? [];

    if (transactions.isEmpty) {
      return Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.grey),
        width: 0.025 * responsiveUi().IncreaseWidth(width),
        height: 0.025 * responsiveUi().IncreaseWidth(width),
        alignment: Alignment.bottomRight,
        margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
      );
    } else if (transactions[0].outDateTime == null) {
      return Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.green),
        width: 0.025 * responsiveUi().IncreaseWidth(width),
        height: 0.025 * responsiveUi().IncreaseWidth(width),
        alignment: Alignment.bottomRight,
        margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
      );
    } else {
      return Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.red),
        width: 0.025 * responsiveUi().IncreaseWidth(width),
        height: 0.025 * responsiveUi().IncreaseWidth(width),
        alignment: Alignment.bottomRight,
        margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
      );
    }
  }

  Widget _buildProfileImage(BuildContext context, int index) {
    final photo = immediateMyTeam[index].employee?.photo;

    if (photo == null || photo.isEmpty || photo == 'null') {
      return UserImageAlt(
        immediateMyTeam[index].employee?.displayName ?? '',
        MediaQuery.of(context).size.width * 0.05,
      );
    } else {
      return CircleAvatar(
        backgroundColor: Colors.white,
        radius: 0.05 * responsiveUi().IncreaseHeight(height),
        backgroundImage: CachedNetworkImageProvider(
          "${AppColors.baseURL}uploads/user/photo/$photo",
        ),
      );
    }
  }
}
