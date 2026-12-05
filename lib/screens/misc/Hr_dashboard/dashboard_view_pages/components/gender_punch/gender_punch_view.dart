import 'package:flutter/material.dart';
import 'package:hrms/models/menu/HR_Dashboard/gender_data_model.dart' as ga;
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/responsive_ui/size_config.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../shared/chart_series_builders.dart';

class GenderPunchView extends StatelessWidget {
  final ga.Data? maleGenderData;
  final ga.Data? femaleGenderData;
  final ga.Data? otherGenderData;
  final bool loading;
  final VoidCallback onFilterPressed;

  const GenderPunchView({
    Key? key,
    required this.maleGenderData,
    required this.femaleGenderData,
    required this.otherGenderData,
    required this.loading,
    required this.onFilterPressed,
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
                  "Gender Wise Punch-In Punch-Out Status",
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
                  height: MediaQuery.of(context).size.height * 0.3,
                  child: const Center(child: CircularProgressIndicator()),
                )
              : Column(
                  children: [
                    _buildGenderCard(context, 'MALE', maleGenderData, Colors.blue),
                    const SizedBox(height: 15),
                    _buildGenderCard(context, 'FEMALE', femaleGenderData, Colors.pink),
                    const SizedBox(height: 15),
                    _buildGenderCard(context, 'OTHER', otherGenderData, Colors.purple),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildGenderCard(BuildContext context, String gender, ga.Data? data, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.person,
                      color: accentColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(gender,
                      style: setTitleStyle(context).copyWith(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        color: Colors.blueGrey.shade800,
                      )),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('TOTAL STAFF', style: setGreySub2TitleStyle(context)),
                  Text('${data?.allActiveUser ?? 0}',
                      style: setBiggerTitleStyle(context).copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      )),
                ],
              ),
            ],
          ),
          const Divider(height: 30),
          Column(
            children: [
              // Donut Chart
              SizedBox(
                height: 30.w,
                child: SfCircularChart(
                  margin: EdgeInsets.zero,
                  series: <CircularSeries>[
                    DoughnutSeries<ChartAttendanceData, String>(
                      dataSource: [
                        ChartAttendanceData(x: 'Punch In', y: data?.totalPunchin ?? 0, pointColor: Colors.green),
                        ChartAttendanceData(x: 'Punch Out', y: data?.totalPunchout ?? 0, pointColor: Colors.orange),
                        ChartAttendanceData(x: 'Leave', y: data?.totalOnLeave ?? 0, pointColor: Colors.pink),
                        ChartAttendanceData(
                            x: 'Not Punch In', y: data?.totalNotpunchin ?? 0, pointColor: Colors.grey.shade700),
                        ChartAttendanceData(x: 'Weekoff', y: data?.totalWeekoff ?? 0, pointColor: Colors.blue),
                        ChartAttendanceData(x: 'Holiday', y: data?.totalOnHoliday ?? 0, pointColor: Colors.cyan),
                      ],
                      xValueMapper: (ChartAttendanceData data, _) => data.x as String,
                      yValueMapper: (ChartAttendanceData data, _) => data.y,
                      pointColorMapper: (ChartAttendanceData data, _) => data.pointColor,
                      innerRadius: '75%',
                      radius: '100%',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              // Status Grid
              Column(
                children: [
                  Row(
                    children: [
                      _buildStatusChip(
                        label: 'PUNCH IN',
                        value: '${data?.totalPunchin ?? 0}',
                        color: Colors.green,
                        icon: Icons.login_rounded,
                      ),
                      const SizedBox(width: 8),
                      _buildStatusChip(
                        label: 'PUNCH OUT',
                        value: '${data?.totalPunchout ?? 0}',
                        color: Colors.orange,
                        icon: Icons.logout_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildStatusChip(
                        label: 'LEAVE',
                        value: '${data?.totalOnLeave ?? 0}',
                        color: Colors.pink,
                        icon: Icons.calendar_today_rounded,
                      ),
                      const SizedBox(width: 8),
                      _buildStatusChip(
                        label: 'NOT-PUNCH IN',
                        value: '${data?.totalNotpunchin ?? 0}',
                        color: Colors.grey,
                        icon: Icons.block_flipped,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _buildBottomChip(
                icon: Icons.event_seat,
                label: 'WEEKOFF: ${data?.totalWeekoff ?? 0}',
                color: Colors.blue,
              ),
              const SizedBox(width: 10),
              _buildBottomChip(
                icon: Icons.umbrella_rounded,
                label: 'HOLIDAY: ${data?.totalOnHoliday ?? 0}',
                color: Colors.cyan,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip({
    required String label,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Icon(icon, size: 3.w, color: color),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.15)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 4.w, color: color),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: color.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
