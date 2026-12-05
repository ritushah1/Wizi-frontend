import 'package:flutter/material.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/request_box_model.dart' as box;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class RequestBoxView extends StatelessWidget {
  final box.Data? requestBox;
  final bool loading;
  final Widget? filterSummary;

  const RequestBoxView({
    Key? key,
    required this.requestBox,
    required this.loading,
    this.filterSummary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Request Box",
                style: setTitleStyle(context),
              ),
            ],
          ),
          if (filterSummary != null) filterSummary!,
          Stack(
            children: [
              Visibility(
                visible: !loading || requestBox != null,
                child: requestBox != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildRequestCard(
                                    context,
                                    title: "Leave",
                                    approve: "Approve",
                                    pending: "Pending",
                                    rejected: "Rejected",
                                    approveValue:
                                        "${requestBox?.approvedLeave == null || requestBox?.approvedLeave == "" ? "" : requestBox?.approvedLeave}",
                                    pendingValue:
                                        "${requestBox?.pendingLeave == null || requestBox?.pendingLeave == "" ? "" : requestBox?.pendingLeave}",
                                    rejectedValue:
                                        "${requestBox?.rejectedLeave == null || requestBox?.rejectedLeave == "" ? "" : requestBox?.rejectedLeave}",
                                  ),
                                  _buildRequestCard(
                                    context,
                                    title: "Advance",
                                    approve: "Approve",
                                    pending: "Pending",
                                    rejected: "Rejected",
                                    approveValue:
                                        "${requestBox?.approvedAdvance == null || requestBox?.approvedAdvance == "" ? "" : requestBox?.approvedAdvance}",
                                    pendingValue:
                                        "${requestBox?.pendingAdvance == null || requestBox?.pendingAdvance == "" ? "" : requestBox?.pendingAdvance}",
                                    rejectedValue:
                                        "${requestBox?.rejectedAdvance == null || requestBox?.rejectedAdvance == "" ? "" : requestBox?.rejectedAdvance}",
                                  )
                                ],
                              ),
                              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildRequestCard(
                                    context,
                                    title: "Loan",
                                    approve: "Approve",
                                    pending: "Pending",
                                    rejected: "Rejected",
                                    approveValue:
                                        "${requestBox?.approvedLoan == null || requestBox?.approvedLoan == "" ? "" : requestBox?.approvedLoan}",
                                    pendingValue:
                                        "${requestBox?.pendingLoan == null || requestBox?.pendingLoan == "" ? "" : requestBox?.pendingLoan}",
                                    rejectedValue:
                                        "${requestBox?.rejectedLoan == null || requestBox?.rejectedLoan == "" ? "" : requestBox?.rejectedLoan}",
                                  ),
                                  _buildRequestCard(
                                    context,
                                    title: "Expense",
                                    approve: "Approve",
                                    pending: "Pending",
                                    rejected: "Rejected",
                                    approveValue:
                                        "${requestBox?.approvedExpense == null || requestBox?.approvedExpense == "" ? "" : requestBox?.approvedExpense}",
                                    pendingValue:
                                        "${requestBox?.pendingExpense == null || requestBox?.pendingExpense == "" ? "" : requestBox?.pendingExpense}",
                                    rejectedValue:
                                        "${requestBox?.rejectedExpense == null || requestBox?.rejectedExpense == "" ? "" : requestBox?.rejectedExpense}",
                                  )
                                ],
                              ),
                              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                              _buildOvertimeCard(context),
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.01,
                          ),
                        ],
                      )
                    : const Center(
                        child: EmptyWidget(msg: "Data Not Found|"),
                      ),
              ),
              Visibility(visible: loading, child: const Center(child: CircularProgressIndicator()))
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRequestCard(
    BuildContext context, {
    required String title,
    required String approve,
    required String pending,
    required String rejected,
    required String approveValue,
    required String pendingValue,
    required String rejectedValue,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: MediaQuery.of(context).size.width * 0.4,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: setTitleStyle(context),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Row(
            children: [
              SizedBox(width: MediaQuery.of(context).size.width * 0.02),
              Text(approve),
              SizedBox(width: MediaQuery.of(context).size.width * 0.1),
              Flexible(
                child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      "$approveValue",
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.fade,
                      style: const TextStyle(color: Colors.white),
                    )),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.015),
          Row(
            children: [
              SizedBox(width: MediaQuery.of(context).size.width * 0.02),
              Text(pending),
              SizedBox(width: MediaQuery.of(context).size.width * 0.105),
              Flexible(
                child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: Colors.yellow.shade600, borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      "$pendingValue",
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.fade,
                      style: const TextStyle(color: Colors.white),
                    )),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.015),
          Row(
            children: [
              SizedBox(width: MediaQuery.of(context).size.width * 0.02),
              Text(rejected),
              SizedBox(width: MediaQuery.of(context).size.width * 0.098),
              Flexible(
                child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      "$rejectedValue",
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.fade,
                      style: const TextStyle(color: Colors.white),
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOvertimeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Over Time",
            style: setTitleStyle(context),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: MediaQuery.of(context).size.width * 0.02),
                  const Text("Approve"),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                  Container(
                      alignment: Alignment.center,
                      width: 25,
                      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(10)),
                      child: Text(
                        "${requestBox?.approvedOvertime == null || requestBox?.approvedOvertime == "" ? "" : requestBox?.approvedOvertime}",
                        style: const TextStyle(color: Colors.white),
                      )),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: MediaQuery.of(context).size.width * 0.02),
                  const Text("Pending"),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                  Container(
                      alignment: Alignment.center,
                      width: 25,
                      decoration: BoxDecoration(color: Colors.yellow.shade600, borderRadius: BorderRadius.circular(10)),
                      child: Text(
                        "${requestBox?.pendingOvertime == null || requestBox?.pendingOvertime == "" ? "" : requestBox?.pendingOvertime}",
                        style: const TextStyle(color: Colors.white),
                      )),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: MediaQuery.of(context).size.width * 0.02),
                  const Text("Rejected"),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                  Container(
                    alignment: Alignment.center,
                    width: 25,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "${requestBox?.rejectedOvertime == null || requestBox?.rejectedOvertime == "" ? "" : requestBox?.rejectedOvertime}",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
