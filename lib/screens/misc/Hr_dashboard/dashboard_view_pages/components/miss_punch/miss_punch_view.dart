import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/models/menu/HR_Dashboard/misspunchout_report_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class MissPunchView extends StatelessWidget {
  final List<Data> missPunchList;
  final bool loading;
  final int? cmpId;
  final VoidCallback onFilterPressed;
  final Function(int?, String, String, String) onItemTapped;

  const MissPunchView({
    Key? key,
    required this.missPunchList,
    required this.loading,
    required this.cmpId,
    required this.onFilterPressed,
    required this.onItemTapped,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Miss Punch",
                  style: setTitleStyle(context),
                ),
              ),
              TextButton(
                onPressed: onFilterPressed,
                child: const Text("Filter Data"),
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(15),
          child: loading
              ? SizedBox(
                  height: MediaQuery.of(context).size.height * 0.55,
                  child: const Center(child: CircularProgressIndicator()),
                )
              : missPunchList.isEmpty
                  ? const EmptyWidget(msg: "Data not found!")
                  : ListView.separated(
                      itemCount: missPunchList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) => const SizedBox(height: 15),
                      itemBuilder: (context, index) {
                        final item = missPunchList[index];
                        final user = item.userMaster;
                        final displayName = user?.displayName ?? "";
                        final photoUrl = user?.photo;

                        return InkWell(
                          onTap: () {
                            onItemTapped(
                              item.userMasterID,
                              displayName,
                              item.inDatetime ?? "",
                              item.outDateTime ?? "",
                            );
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.15),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                              border: Border.all(color: Colors.grey.shade100),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    (photoUrl != null && photoUrl.isNotEmpty)
                                        ? CircleAvatar(
                                            radius: 24,
                                            backgroundImage:
                                                NetworkImage("${AppColors.baseURL}uploads/user/photo/$photoUrl"))
                                        : UserImageAlt(
                                            displayName,
                                            40,
                                            radius: 24,
                                          ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            displayName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          if (item.designationID != null && item.designationID != "")
                                            Padding(
                                              padding: const EdgeInsets.only(top: 4),
                                              child: Text(
                                                "${item.designationID}",
                                                style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                                    )
                                  ],
                                ),
                                const Divider(height: 24),
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: Colors.green.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: const Icon(Icons.login, size: 16, color: Colors.green),
                                        ),
                                        const SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Punch In",
                                                style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
                                            Text(
                                              formatIndianDateAndTime(item.inDatetime.toString()),
                                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: Colors.red.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: const Icon(Icons.logout, size: 16, color: Colors.red),
                                        ),
                                        const SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Punch Out",
                                                style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
                                            Text(
                                              item.outDateTime != null
                                                  ? formatIndianDateAndTime(item.outDateTime.toString())
                                                  : "--:--",
                                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }
}
