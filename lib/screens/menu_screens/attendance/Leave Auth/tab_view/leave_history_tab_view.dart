import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave Auth/tab_view/approved_leave_tab.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave Auth/tab_view/pending_leave_tab.dart';

class LeaveHistoryInnerView extends StatefulWidget {
  final String userMasterId;

  const LeaveHistoryInnerView({
    super.key,
    required this.userMasterId,
  });

  @override
  State<LeaveHistoryInnerView> createState() => _LeaveHistoryInnerViewState();
}

class _LeaveHistoryInnerViewState extends State<LeaveHistoryInnerView> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: CupertinoSlidingSegmentedControl<int>(
            groupValue: _selectedIndex,
            thumbColor: colorScheme.primary,
            backgroundColor: colorScheme.surfaceContainerHighest,
            onValueChanged: (value) {
              if (value == null) return;
              setState(() => _selectedIndex = value);
            },
            children: {
              0: _SegmentLabel(
                label: 'Pending',
                selected: _selectedIndex == 0,
              ),
              1: _SegmentLabel(
                label: 'Approved',
                selected: _selectedIndex == 1,
              ),
            },
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: _selectedIndex,
            children: [
              PendingLeaveTabScreen(
                userMasterId: widget.userMasterId,
              ),
              ApprovedLeaveTabScreen(
                userMasterId: widget.userMasterId,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SegmentLabel extends StatelessWidget {
  final String label;
  final bool selected;

  const _SegmentLabel({
    required this.label,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: selected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
            ),
      ),
    );
  }
}
