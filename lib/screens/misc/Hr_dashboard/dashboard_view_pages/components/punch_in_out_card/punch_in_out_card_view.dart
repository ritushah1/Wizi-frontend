import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/punchin_punchout_dashboard_model.dart' as punch;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class PunchInOutCardView extends StatelessWidget {
  final List<punch.Data> punchInPunchOutList;
  final bool loading;
  final VoidCallback onFilterPressed;
  final Widget Function(int) cardBuilder;

  const PunchInOutCardView({
    Key? key,
    required this.punchInPunchOutList,
    required this.loading,
    required this.onFilterPressed,
    required this.cardBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: primaryDecoration(),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Punch In & Punch Out",
                    style: setTitleStyle(context),
                  ),
                  TextButton(
                    onPressed: onFilterPressed,
                    child: const Text("Filter Data"),
                  )
                ],
              ),
              Stack(
                children: [
                  Visibility(
                    visible: !loading || punchInPunchOutList.isNotEmpty,
                    child: punchInPunchOutList.isNotEmpty
                        ? ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: punchInPunchOutList.length,
                            itemBuilder: (context, index) {
                              return cardBuilder(index);
                            },
                          )
                        : const Center(
                            child: EmptyWidget(msg: "Data Not Found!"),
                          ),
                  ),
                  Visibility(
                      visible: loading,
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
