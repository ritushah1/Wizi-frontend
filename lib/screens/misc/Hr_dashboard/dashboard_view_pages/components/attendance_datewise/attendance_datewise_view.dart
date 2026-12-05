import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/attendance_datewise_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class AttendanceDateWiseView extends StatelessWidget {
  final AttendanceDateWiseData? data;
  final bool loading;
  final bool hasFilters;
  final VoidCallback onFilterPressed;
  final VoidCallback onClearFilters;

  const AttendanceDateWiseView({
    super.key,
    required this.data,
    required this.loading,
    required this.hasFilters,
    required this.onFilterPressed,
    required this.onClearFilters,
  });

  // Map field key → display label + color
  static const Map<String, _FieldMeta> _fieldMeta = {
    'P': _FieldMeta('Present', Color(0xFF4CAF50)),
    'HFD': _FieldMeta('Half Day', Color(0xFFFF9800)),
    'A': _FieldMeta('Absent', Color(0xFFF44336)),
    'W': _FieldMeta('Week Off', Color(0xFF2196F3)),
    'H': _FieldMeta('Holiday', Color(0xFF00BCD4)),
    'Present On Weekoff': _FieldMeta('Present On Weekoff', Color(0xFF9C27B0)),
    'Present On Holiday': _FieldMeta('Present On Holiday', Color(0xFFE91E63)),
    'Approved Leave': _FieldMeta('Approved Leave', Color(0xFF795548)),
    'Pending Leave': _FieldMeta('Pending Leave', Color(0xFFFF5722)),
    'Approved OD': _FieldMeta('Approved OD', Color(0xFF607D8B)),
    'Pending OD': _FieldMeta('Pending OD', Color(0xFF9E9E9E)),
  };

  List<CartesianSeries<AttendanceDateWiseEntry, String>> _buildSeries(AttendanceDateWiseData d) {
    final series = <CartesianSeries<AttendanceDateWiseEntry, String>>[];

    void addIfVisible(bool visible, String key, num Function(AttendanceDateWiseEntry) yVal) {
      if (!visible) return;
      final meta = _fieldMeta[key]!;
      series.add(
        ColumnSeries<AttendanceDateWiseEntry, String>(
          name: meta.label,
          color: meta.color,
          dataSource: d.dateWiseData,
          xValueMapper: (e, _) => e.formattedDate,
          yValueMapper: (e, _) => yVal(e),
          dataLabelSettings: const DataLabelSettings(isVisible: false),
        ),
      );
    }

    addIfVisible(d.showPresent, 'P', (e) => e.p);
    addIfVisible(d.showHalfDay, 'HFD', (e) => e.hfd);
    addIfVisible(d.showAbsent, 'A', (e) => e.a);
    addIfVisible(d.showWeekoff, 'W', (e) => e.w);
    addIfVisible(d.showHoliday, 'H', (e) => e.h);
    addIfVisible(d.showPresentOnWeekoff, 'Present On Weekoff', (e) => e.presentOnWeekoff);
    addIfVisible(d.showPresentOnHoliday, 'Present On Holiday', (e) => e.presentOnHoliday);
    addIfVisible(d.showApprovedLeave, 'Approved Leave', (e) => e.approvedLeave);
    addIfVisible(d.showPendingLeave, 'Pending Leave', (e) => e.pendingLeave);
    addIfVisible(d.showApprovedOD, 'Approved OD', (e) => e.approvedOD);
    addIfVisible(d.showPendingOD, 'Pending OD', (e) => e.pendingOD);

    return series;
  }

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
            children: [
              // ── Header ──────────────────────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: Text('Attendance', style: setTitleStyle(context)),
                  ),
                  if (hasFilters)
                    TextButton(
                      onPressed: onClearFilters,
                      child: const Text('Clear'),
                    ),
                  TextButton(
                    onPressed: onFilterPressed,
                    child: const Text('Filter Data'),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // ── Body ────────────────────────────────────────────────
              Stack(
                children: [
                  _buildBody(context),
                  if (loading)
                    Positioned.fill(
                      child: Container(
                        color: Colors.white60,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (data == null && !loading) {
      return const SizedBox(
        height: 160,
        child: Center(child: EmptyWidget(msg: 'No data found')),
      );
    }
    if (data == null && loading) {
      return const SizedBox(
        height: 160,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (data!.dateWiseData.isEmpty) {
      return const EmptyWidget(msg: 'Data not found!');
    }

    final series = _buildSeries(data!);

    return SfCartesianChart(
      legend: Legend(
        isVisible: true,
        position: LegendPosition.bottom,
        overflowMode: LegendItemOverflowMode.scroll,
      ),
      primaryXAxis: CategoryAxis(
        majorGridLines: const MajorGridLines(width: 0),
        labelRotation: -45,
        labelStyle: const TextStyle(fontSize: 10),
      ),
      primaryYAxis: NumericAxis(),
      tooltipBehavior: TooltipBehavior(enable: true),
      series: series,
    );
  }
}

class _FieldMeta {
  final String label;
  final Color color;
  const _FieldMeta(this.label, this.color);
}
