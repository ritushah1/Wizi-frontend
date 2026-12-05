import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:provider/provider.dart';

class EmployeeCard extends StatelessWidget {
  final String displayName;
  final String? profilePicUrl;
  final BuildContext context;
  final int? userMasterID;
  final String code;
  final String? number;
  final String branch;
  final String designation;
  final String department;
  final double width;
  final bool withDivider;

  const EmployeeCard(
      {super.key,
      required this.displayName,
      required this.code,
      this.number,
      required this.branch,
      required this.designation,
      required this.department,
      required this.width,
      required this.context,
      this.userMasterID,
      required this.profilePicUrl,
      this.withDivider = true});

  bool isNotEmpty(String input) {
    if (input.trim().isEmpty) {
      return false;
    } else {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    return Column(
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey),
              ),
              child: Center(
                child: profilePicUrl != null && profilePicUrl != ''
                    ? CircleAvatar(
                        radius: MediaQuery.of(context).size.width * 0.07,
                        backgroundColor: Colors.transparent,
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: '${AppColors.baseURL}uploads/user/photo/${profilePicUrl ?? ""}',
                            fit: BoxFit.cover,
                            width: width * 0.14,
                            height: width * 0.14,
                            errorWidget: (context, error, stackTrace) => UserImageAlt(
                              displayName ?? '',
                              width * 0.05,
                              radius: width * 0.07,
                            ),
                          ),
                        ),
                      )
                    : UserImageAlt(
                        displayName ?? '',
                        width * 0.05,
                        radius: width * 0.07,
                      ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: [
                      Text(displayName, style: setTitleStyle(context)),
                      if (code.trim().toString().isNotEmpty)
                        Text("( ${code} )",
                            style: setGreySubTitleStyle(context)
                                .copyWith(fontWeight: FontWeight.w500, color: Colors.black)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  if (profileFields.shouldShow(ProfileFieldKeys.contact) && number != null && isNotEmpty(number!))
                    Text(number!,
                        style:
                            setGreySubTitleStyle(context).copyWith(color: Colors.black, fontWeight: FontWeight.w500)),
                  if (profileFields.shouldShow(ProfileFieldKeys.designation) && isNotEmpty(designation))
                    Text(designation,
                        style:
                            setGreySubTitleStyle(context).copyWith(color: Colors.black, fontWeight: FontWeight.w500)),
                  if (profileFields.shouldShow(ProfileFieldKeys.branch) && isNotEmpty(branch))
                    Text(branch,
                        style:
                            setGreySubTitleStyle(context).copyWith(color: Colors.black, fontWeight: FontWeight.w500)),
                  if (profileFields.shouldShow(ProfileFieldKeys.department) && isNotEmpty(department))
                    Text(department,
                        style:
                            setGreySubTitleStyle(context).copyWith(color: Colors.black, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            if (userMasterID != null)
              IconButton(
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UserInfoScreen(userId: userMasterID)),
                  );
                },
                icon: const Icon(Icons.info_outline, color: AppColors.infoIconColor),
                tooltip: "View more details",
              )
          ],
        ),
        if (withDivider)
          const Divider(
            thickness: 1,
          ),
      ],
    );
  }
}
