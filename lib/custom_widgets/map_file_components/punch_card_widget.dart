import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/responsive_ui/app_text_styles.dart';
import 'package:hrms/responsive_ui/size_config.dart';
import 'package:hrms/models/misc/user_working_hrs_model.dart' as uw;

class BuildWorkingHoursCard extends StatefulWidget {
  final bool isLoading;
  final uw.Data? userWorkingHoursData;

  const BuildWorkingHoursCard({
    super.key,
    this.isLoading = false,
    this.userWorkingHoursData,
  });

  @override
  State<BuildWorkingHoursCard> createState() => _BuildWorkingHoursCardState();
}

class _BuildWorkingHoursCardState extends State<BuildWorkingHoursCard> {
  String _userName = 'User';
  bool _isPunchedIn = false;
  bool _showTimerUI = false; // Track whether to show timer UI or greeting card
  bool _isInitializing = true; // Track if we're still determining which UI to show
  String _currentTimer = '00:00';
  String _totalWorkingHours = '--:--';
  double _progressValue = 0.0;
  String _shiftInTime = '--:--';
  String _shiftOutTime = '--:--';
  String? _timeLeftInShift;
  Timer? _timer;
  int _baseMinutes = 0;
  DateTime? _lastApiCallTime;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  @override
  void didUpdateWidget(BuildWorkingHoursCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userWorkingHoursData != widget.userWorkingHoursData) {
      _initializeData();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _initializeData() async {
    _timer?.cancel();

    setState(() {
      _isInitializing = true;
    });

    if (widget.userWorkingHoursData != null) {
      final data = widget.userWorkingHoursData!;

      // Check punch status from SharedPreferences
      // Note: direction is opposite - 'out' means user is punched in
      // If null, user hasn't punched in yet (first time login)
      final prefs = await SharedPreferences.getInstance();
      final direction = prefs.getString('direction');
      _isPunchedIn = direction == 'out';

      _userName = data.displayName ?? 'User';

      // Handle missing shift data with fallbacks
      _shiftInTime = data.shiftIntime ?? '--:--';
      _shiftOutTime = data.shiftOutTime ?? '--:--';
      _totalWorkingHours = data.totalWorkingHours != null ? '${data.totalWorkingHours}:00' : '--:--';
      _baseMinutes = data.completeWorkingMinutes ?? 0;
      _timeLeftInShift = data.remainingWorkingTime;
      _lastApiCallTime = DateTime.now(); // Store when we got the API data

      // Check if user has worked today (has completed minutes)
      final hasWorkedToday = _baseMinutes > 0;

      if (_isPunchedIn) {
        // User is actively punched in - start live timer
        _showTimerUI = true;
        _startLiveTimer();
      } else if (hasWorkedToday) {
        // User has punched out but has worked today - show frozen timer
        _showTimerUI = true;
        _updateWorkingHours(); // Update once to show the time
      } else {
        // User hasn't punched in yet today - show greeting card
        _showTimerUI = false;
        await _loadFromSharedPreferences();
      }
    } else {
      await _loadFromSharedPreferences();
    }

    if (mounted) {
      setState(() {
        _isInitializing = false;
      });
    }
  }

  Future<void> _loadFromSharedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final fname = prefs.getString('user_fname') ?? '';

    if (mounted) {
      setState(() {
        _userName = fname.trim().isEmpty ? 'User' : fname.trim();
      });
    }
  }

  void _startLiveTimer() {
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      _updateWorkingHours();
    });

    _updateWorkingHours();
  }

  void _updateWorkingHours() {
    if (!mounted || widget.userWorkingHoursData == null || _lastApiCallTime == null) return;

    final data = widget.userWorkingHoursData!;

    // Calculate elapsed minutes since API call
    final now = DateTime.now();
    final elapsedMinutesSinceApi = now.difference(_lastApiCallTime!).inMinutes;

    // Add elapsed minutes to base minutes from API
    final currentMinutes = _baseMinutes + elapsedMinutesSinceApi;
    final hours = currentMinutes ~/ 60;
    final minutes = currentMinutes % 60;

    // Calculate progress - handle missing shift data
    final totalMinutes = data.totalWorkingMinutes ?? 0;
    final progress = totalMinutes > 0 ? currentMinutes / totalMinutes : 0.0;

    // Calculate remaining time dynamically
    String? remainingTime;
    if (totalMinutes > 0 && currentMinutes < totalMinutes) {
      final remainingMinutes = totalMinutes - currentMinutes;
      final remHours = remainingMinutes ~/ 60;
      final remMins = remainingMinutes % 60;
      remainingTime = '${remHours}h ${remMins}m left';
    } else if (totalMinutes > 0 && currentMinutes >= totalMinutes) {
      remainingTime = 'Completed';
    }

    setState(() {
      _currentTimer = '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';
      _progressValue = progress.clamp(0.0, 1.0);
      _timeLeftInShift = remainingTime;
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: widget.userWorkingHoursData == null || widget.isLoading || _isInitializing,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12).copyWith(bottom: 0),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(
            left: BorderSide(color: AppColors.primaryColor, width: 6),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: _showTimerUI ? _buildPunchedInUI(context) : _buildNotPunchedInUI(context),
      ),
    );
  }

  Widget _buildPunchedInUI(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _currentTimer,
              style: context.headingLarge.copyWith(
                color: AppColors.primaryColor,
                fontSize: 22.sp,
                fontFamily: 'PlusJakartaSans',
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'TOTAL WORKING HOURS',
                  style: context.captionSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 8.sp,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _totalWorkingHours,
                  style: context.labelLarge.copyWith(
                    color: Colors.black,
                    fontFamily: 'PlusJakartaSans',
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final progressWidth = (constraints.maxWidth * _progressValue).clamp(24.0, constraints.maxWidth);
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 20,
                color: Colors.grey[200],
                child: Row(
                  children: [
                    if (_progressValue > 0)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        width: progressWidth,
                        padding: const EdgeInsets.all(3),
                        alignment: Alignment.centerRight,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          gradient: LinearGradient(
                            colors: [Color(0xFFFACC15), Color(0xFFF97316)],
                          ),
                        ),
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: _buildShiftInfo(context, 'SHIFT IN', _shiftInTime, isOut: false),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildShiftInfo(context, 'SHIFT OUT', _shiftOutTime, isOut: true, timeLeft: _timeLeftInShift),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildNotPunchedInUI(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_getGreeting()}, $_userName 👋',
                    style: context.headingLarge.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 18.sp,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Today, ${DateFormat('EEE dd MMM').format(DateTime.now())}',
                    style: context.bodySmall.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 24),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Icon(
                  Icons.access_time_filled,
                  color: AppColors.primaryColor,
                  size: 28,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 24,
            color: Colors.grey[200],
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 24,
                height: 24,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShiftInfo(BuildContext context, String label, String time, {required bool isOut, String? timeLeft}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: context.captionSmall.copyWith(
              letterSpacing: 0.5,
              color: Colors.grey.shade700,
              fontSize: 8.sp,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            time,
            style: context.labelMedium.copyWith(
              color: isOut ? Colors.grey[400] : Colors.black,
            ),
          ),
          if (timeLeft != null) ...[
            const SizedBox(height: 3),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                timeLeft,
                style: context.captionSmall.copyWith(
                  color: Colors.orange.shade900,
                  fontWeight: FontWeight.bold,
                  fontSize: 8.sp,
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }
}
