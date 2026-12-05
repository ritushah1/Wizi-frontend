import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/branch_designation_employee_count_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class BranchDesignationEmployeeCountView extends StatelessWidget {
  final List<BranchDesignationEmployeeCountData> data;
  final int totalEmployees;
  final int totalCount;
  final int page;
  final int limit;
  final bool loading;
  final bool hasFilters;
  final VoidCallback onFilterPressed;
  final VoidCallback onClearFilters;
  final VoidCallback? onPreviousPage;
  final VoidCallback? onNextPage;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onExportPressed;

  const BranchDesignationEmployeeCountView({
    super.key,
    required this.data,
    required this.totalEmployees,
    required this.totalCount,
    required this.page,
    required this.limit,
    required this.loading,
    required this.hasFilters,
    required this.onFilterPressed,
    required this.onClearFilters,
    required this.onPreviousPage,
    required this.onNextPage,
    required this.onPageChanged,
    required this.onExportPressed,
  });

  @override
  Widget build(BuildContext context) {
    final totalPages = totalCount == 0 ? 1 : (totalCount / limit).ceil();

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
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Branch Designation Wise Employee Count',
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
              Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (data.isEmpty && !loading)
                        const EmptyWidget(msg: 'Data not found!')
                      else if (data.isNotEmpty) ...[
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            headingRowColor: WidgetStatePropertyAll(Colors.grey.shade100),
                            columns: const [
                              DataColumn(label: Text('Branch')),
                              DataColumn(label: Text('Designation')),
                              DataColumn(label: Text('Employee Count'), numeric: true),
                            ],
                            rows: data
                                .map(
                                  (item) => DataRow(
                                    cells: [
                                      DataCell(Text(item.branch)),
                                      DataCell(Text(item.designation)),
                                      DataCell(Text('${item.employeeCount}')),
                                    ],
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                          color: Colors.grey.shade100,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total Employees', style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('$totalEmployees', style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ] else if (loading)
                        const SizedBox(
                          height: 160,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                    ],
                  ),
                  if (loading && data.isNotEmpty)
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
                          final isSelected = pageNum == page;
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
