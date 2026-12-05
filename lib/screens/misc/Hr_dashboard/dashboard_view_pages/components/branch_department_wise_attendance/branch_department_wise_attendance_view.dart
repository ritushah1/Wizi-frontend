import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/branch_department_wise_attendance_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class BranchDepartmentWiseAttendanceView extends StatelessWidget {
  final List<BranchDepartmentAttendanceData> data;
  final bool loading;
  final bool hasFilters;
  final int currentPage;
  final int totalCount;
  final int pageSize;
  final VoidCallback onFilterPressed;
  final VoidCallback onClearFilters;
  final VoidCallback? onPreviousPage;
  final VoidCallback? onNextPage;
  final ValueChanged<int> onPageChanged;
  final Map<String, dynamic>? totals;
  final VoidCallback onExportPressed;

  const BranchDepartmentWiseAttendanceView({
    super.key,
    required this.data,
    required this.loading,
    required this.hasFilters,
    required this.currentPage,
    required this.totalCount,
    required this.pageSize,
    required this.onFilterPressed,
    required this.onClearFilters,
    required this.onPreviousPage,
    required this.onNextPage,
    required this.onPageChanged,
    this.totals,
    required this.onExportPressed,
  });

  @override
  Widget build(BuildContext context) {
    final totalPages = totalCount == 0 ? 1 : (totalCount / pageSize).ceil();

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
                      'Branch Department Wise Attendance',
                      style: setTitleStyle(context),
                    ),
                  ),
                  if (hasFilters)
                    TextButton(
                      onPressed: onClearFilters,
                      child: const Text('Clear'),
                    ),
                  if (data.isNotEmpty && !loading)
                    IconButton(
                      onPressed: onExportPressed,
                      icon: const Icon(Icons.download_rounded),
                      tooltip: 'Export',
                      color: Theme.of(context).primaryColor,
                    ),
                  TextButton(
                    onPressed: onFilterPressed,
                    child: const Text('Filter Data'),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // ── Body ────────────────────────────────────────────────────
              Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (data.isEmpty && !loading)
                        const EmptyWidget(msg: 'Data not found!')
                      else ...[
                        if (data.isEmpty && loading)
                          const SizedBox(
                            height: 160,
                            child: SizedBox.shrink(),
                          )
                        else ...[
                          // ── Table ────────────────────────────────────────────────
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              headingRowColor: WidgetStatePropertyAll(Colors.grey.shade100),
                              columns: [
                                const DataColumn(label: Text('Branch')),
                                const DataColumn(label: Text('Department')),
                                const DataColumn(label: Text('Present')),
                                const DataColumn(label: Text('Half Day')),
                                const DataColumn(label: Text('Absent')),
                                const DataColumn(label: Text('Week Off')),
                                const DataColumn(label: Text('Holiday')),
                                const DataColumn(label: Text('Present On Weekoff')),
                                const DataColumn(label: Text('Present On Holiday')),
                                const DataColumn(label: Text('Approved Leave')),
                                const DataColumn(label: Text('Pending Leave')),
                                const DataColumn(label: Text('Approved OD')),
                                const DataColumn(label: Text('Pending OD')),
                                const DataColumn(label: Text('Total')),
                              ],
                              rows: [
                                ...data.map((item) => DataRow(cells: [
                                      DataCell(Text(item.branch)),
                                      DataCell(Text(item.department)),
                                      DataCell(Text('${item.p}')),
                                      DataCell(Text('${item.hfd}')),
                                      DataCell(Text('${item.a}')),
                                      DataCell(Text('${item.w}')),
                                      DataCell(Text('${item.h}')),
                                      DataCell(Text('${item.presentOnWeekoff}')),
                                      DataCell(Text('${item.presentOnHoliday}')),
                                      DataCell(Text('${item.approvedLeave}')),
                                      DataCell(Text('${item.pendingLeave}')),
                                      DataCell(Text('${item.approvedOd}')),
                                      DataCell(Text('${item.pendingOd}')),
                                      DataCell(Text('${item.total}')),
                                    ])),
                                // Total row
                                if (totals != null)
                                  DataRow(
                                    cells: [
                                      const DataCell(Text('Total', style: TextStyle(fontWeight: FontWeight.bold))),
                                      const DataCell(Text('')),
                                      DataCell(Text('${totals!['P'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['HFD'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['A'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['W'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['H'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['Present On Weekoff'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['Present On Holiday'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['Approved Leave'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['Pending Leave'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['Approved OD'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['Pending OD'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                      DataCell(Text('${totals!['Total'] ?? 0}',
                                          style: const TextStyle(fontWeight: FontWeight.bold))),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ],
                  ),
                  if (loading)
                    Positioned.fill(
                      child: Container(
                        color: Colors.white60,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // ── Pagination ──────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back — just icon + text, no border
                  TextButton.icon(
                    onPressed: onPreviousPage,
                    icon: const Icon(Icons.chevron_left, size: 18),
                    label: const Text('Back', style: TextStyle(fontWeight: FontWeight.w600)),
                    style: TextButton.styleFrom(
                      foregroundColor: onPreviousPage != null ? Theme.of(context).primaryColor : Colors.grey,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    ),
                  ),
                  // Page number buttons
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(totalPages, (index) {
                          final pageNum = index + 1;
                          final isSelected = pageNum == currentPage;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: isSelected
                                // Selected: filled button
                                ? ElevatedButton(
                                    onPressed: null,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Theme.of(context).primaryColor,
                                      foregroundColor: Colors.white,
                                      disabledBackgroundColor: Theme.of(context).primaryColor,
                                      disabledForegroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      minimumSize: const Size(36, 36),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      elevation: 0,
                                    ),
                                    child: Text(
                                      '$pageNum',
                                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                                    ),
                                  )
                                // Unselected: plain text, no border
                                : TextButton(
                                    onPressed: () => onPageChanged(pageNum),
                                    style: TextButton.styleFrom(
                                      foregroundColor: Theme.of(context).primaryColor,
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      minimumSize: const Size(36, 36),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    ),
                                    child: Text(
                                      '$pageNum',
                                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                                    ),
                                  ),
                          );
                        }),
                      ),
                    ),
                  ),
                  // Next — just text + icon, no border
                  TextButton.icon(
                    onPressed: onNextPage,
                    icon: const Icon(Icons.chevron_right, size: 18),
                    label: const Text('Next', style: TextStyle(fontWeight: FontWeight.w600)),
                    iconAlignment: IconAlignment.end,
                    style: TextButton.styleFrom(
                      foregroundColor: onNextPage != null ? Theme.of(context).primaryColor : Colors.grey,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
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
}
