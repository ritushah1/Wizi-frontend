import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/misc/no_internet_view.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/network/network.dart';

import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../custom_widgets/misc/empty_widget.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/main.dart';
import 'models/approved_leave_trans_model.dart';

class ApprovedLeaveTabScreen extends StatefulWidget {
  final String userMasterId;
  const ApprovedLeaveTabScreen({
    super.key,
    required this.userMasterId,
  });

  @override
  State<ApprovedLeaveTabScreen> createState() => _ApprovedLeaveTabScreenState();
}

class _ApprovedLeaveTabScreenState extends State<ApprovedLeaveTabScreen> with ConnectivityMixin {
  // State variables
  bool _isLoading = true;
  bool _isPaginationLoading = false;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      await _loadData();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    await _loadData();
  }

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels >= scrollController.position.maxScrollExtent - 100) &&
        (dataList.length < totalCount) &&
        !_isPaginationLoading) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _isPaginationLoading = true;
          _page += 1;
        });
        await _loadData();
      } else {
        connectionToast(context);
      }
    }
  }

  Future<void> _loadData() async {
    // Only show full screen loader on first load
    if (_page == 1) {
      setState(() => _isLoading = true);
    }

    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}userLeaveTransaction/v1/getApprovedLeaveTransactionByUser';
      Map req = {
        "page": _page,
        "limit": "20",
        "userMasterID": widget.userMasterId,
        "exportData": false,
        "fromMonth": "",
        "toMonth": ""
      };

      try {
        var resp = await Network.postRequest<ApprovedLeaveTransactionModel>(
          url: url,
          body: jsonEncode(req),
          fromJson: (json) => ApprovedLeaveTransactionModel.fromJson(json),
        );

        if (resp.status == 200) {
          if (_page == 1) {
            dataList.clear();
          }
          totalCount = resp.totalCount ?? 0;
          if (resp.data != null) {
            dataList.addAll(resp.data!);
          }
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          customToast("Unable to fetch data");
        }
      } catch (e) {
        customToast(AppColors.baseError);
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _isPaginationLoading = false;
          });
        }
      }
    } else {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isPaginationLoading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return loadingProgressbar();
    }
    if (wasOffline && dataList.isEmpty) {
      return const NoInternetView();
    }
    if (dataList.isEmpty) {
      return const EmptyWidget(msg: 'No approved leaves found');
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: RefreshIndicator(
        onRefresh: () async {
          _page = 1;
          await _loadData();
        },
        child: ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.all(16),
          itemCount: dataList.length + 1,
          itemBuilder: (context, index) {
            if (index == dataList.length) {
              return _isPaginationLoading
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.0),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : dataList.length == totalCount && dataList.isNotEmpty
                      ? Container(
                          padding: const EdgeInsets.only(top: 20, bottom: 20),
                          child: const Center(
                            child: Text(
                              'You have fetched all the data',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        )
                      : const SizedBox.shrink();
            }
            return Column(
              children: [
                countWidget(index, totalCount, context),
                LeaveRequestCard(data: dataList[index]),
              ],
            );
          },
        ),
      ),
    );
  }
}

class LeaveRequestCard extends StatelessWidget {
  final Data data;

  const LeaveRequestCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final isApproved = (data.status ?? '').toLowerCase().contains('approve');

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Header: Leave Name & Status ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    data.leaveName ?? 'Leave Request',
                    style: setTitleStyle(context).copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                _StatusChip(
                  label: data.status ?? 'Approved',
                  isPositive: isApproved,
                ),
              ],
            ),

            const SizedBox(height: 8),

            // --- Body Row 1: Date ---
            Row(
              children: [
                Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey.shade600),
                const SizedBox(width: 6),
                Text(
                  "Date:",
                  style: setGreySub2TitleStyle(context).copyWith(fontSize: 11),
                ),
                const SizedBox(width: 4),
                Text(
                  data.date ?? '-',
                  style: setGreySub2TitleStyle(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // --- Body Row 2: Duration ---
            Row(
              children: [
                Icon(Icons.access_time_rounded, size: 14, color: Colors.grey.shade600),
                const SizedBox(width: 6),
                Text(
                  "Duration:",
                  style: setGreySub2TitleStyle(context),
                ),
                const SizedBox(width: 4),
                Text(
                  "${data.days ?? '-'} Days",
                  style: setGreySub2TitleStyle(context).copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey.shade700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final bool isPositive;

  const _StatusChip({
    required this.label,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    // Dynamic coloring based on status
    final bgColor = isPositive ? const Color(0xFFDBF9E8) : const Color(0xFFFFC3BF);
    final textColor = isPositive ? const Color(0xFF4FA365) : const Color(0xFFF64D43);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: textColor),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
