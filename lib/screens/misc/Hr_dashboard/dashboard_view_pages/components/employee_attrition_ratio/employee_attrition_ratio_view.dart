import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/employee_attrition_ratio_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class EmployeeAttritionRatioView extends StatelessWidget {
  final EmployeeAttritionRatioData? data;
  final bool loading;
  final String tillMonthDisplay; // e.g. "May, 2026"
  final bool hasFilters;
  final VoidCallback onFilterPressed;
  final VoidCallback onClearFilters;

  const EmployeeAttritionRatioView({
    super.key,
    required this.data,
    required this.loading,
    required this.tillMonthDisplay,
    required this.hasFilters,
    required this.onFilterPressed,
    required this.onClearFilters,
  });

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
              // ── Header ──────────────────────────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Employee Attrition Ratio',
                      style: setTitleStyle(context),
                    ),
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

              // ── Body ────────────────────────────────────────────────────
              if (loading)
                const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (data == null)
                const EmptyWidget(msg: 'Data not found!')
              else ...[
                // ── Summary stat cards ───────────────────────────────────
                SizedBox(
                  height: 100,
                  child: Row(
                    children: [
                      _statCard(context, 'Active Employee', '${data!.currentActiveEmployee}'),
                      _statCard(context, 'Joined Employee', '${data!.lastMonthJoinedEmployee}'),
                      _statCard(context, 'Left Employee', '${data!.lastMonthLeftEmployee}'),
                      _statCard(context, 'Attrition Ratio (%)', '${data!.lastMonthAttritionRatio}'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Spline area chart ────────────────────────────────────
                if (data!.graphData.isNotEmpty)
                  SfCartesianChart(
                    legend: const Legend(
                      isVisible: true,
                      position: LegendPosition.top,
                    ),
                    primaryXAxis: const CategoryAxis(
                      majorGridLines: MajorGridLines(width: 0),
                      labelRotation: -30,
                      labelStyle: TextStyle(fontSize: 11),
                    ),
                    primaryYAxis: const NumericAxis(),
                    tooltipBehavior: TooltipBehavior(enable: true),
                    series: <CartesianSeries>[
                      // Filled area under the spline
                      SplineAreaSeries<AttritionGraphPoint, String>(
                        name: 'Employee Attrition Ratio (%)',
                        dataSource: data!.graphData,
                        xValueMapper: (p, _) => p.month,
                        yValueMapper: (p, _) => p.attritionRatio,
                        color: Colors.blue.withValues(alpha: 0.25),
                        borderColor: Colors.transparent,
                        splineType: SplineType.natural,
                      ),
                      // Spline line on top
                      SplineSeries<AttritionGraphPoint, String>(
                        name: 'Employee Attrition Ratio (%)',
                        dataSource: data!.graphData,
                        xValueMapper: (p, _) => p.month,
                        yValueMapper: (p, _) => p.attritionRatio,
                        color: Colors.blue,
                        width: 2,
                        splineType: SplineType.natural,
                        markerSettings: MarkerSettings(
                          isVisible: true,
                          color: Colors.blue,
                          borderColor: Colors.blue,
                          height: 8,
                          width: 8,
                        ),
                      ),
                    ],
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(BuildContext context, String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
