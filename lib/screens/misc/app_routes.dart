import 'package:flutter/material.dart';
import 'package:hrms/screens/menu_screens/attendance/admin_comp_off_auth/admin_coff_auth.dart';
import 'package:hrms/screens/menu_screens/attendance/admin_att_c_auth/admin_att_c_auth_list.dart';
import 'package:hrms/screens/menu_screens/attendance/admin_leave_ath/admin_leave_auth.dart';
import 'package:hrms/screens/menu_screens/attendance/reportee_shift_roster/reportee_shift_roaster_filter.dart';
import 'package:hrms/screens/menu_screens/attendance/short_leave/admin_short_leave_auth/admin_short_leave_auth_list.dart';
import 'package:hrms/screens/menu_screens/attendance/extra_day/admin_extra_day/admin_extra_Day_auth.dart';
import 'package:hrms/screens/menu_screens/attendance/extra_day/extra_day_auth/extra_Day_auth.dart';
import 'package:hrms/screens/menu_screens/attendance/work_from_home/my_work_from_home/my_wfh_list_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/work_from_home/wfh_auth/wfh_auth_screen.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/set_org_auth/set_org_authorization_screen.dart';
import '../../base/navigation_route_constants.dart';
import '../menu_screens/attendance/piot_attendance/ewa_list_screen.dart';
import '../menu_screens/attendance/short_leave/my_short_leave/short_leave_list_screen.dart';
import '../menu_screens/attendance/short_leave/short_leave_auth/short_leave_auth_screen.dart';
import '../menu_screens/attendance/short_leave/short_leave_cancellation/sl_cal_filter.dart';
import '../menu_screens/me_menu_screen/department_screen/department_screen.dart';
import '../menu_screens/me_menu_screen/designation_screen/designation_screen.dart';
import '../menu_screens/me_menu_screen/face_verification/face_verification_list.dart';
import '../menu_screens/mood_tracker/mood_tracker_menu_screen.dart';
import '../menu_screens/mood_tracker/my_sentiments_screen.dart';
import '../menu_screens/org_menu_screen/roles/roles_screen.dart';
import '../menu_screens/org_menu_screen/user_permission/user_permission_list_screen.dart';
import '../menu_screens/attendance/attendance_screen.dart';
import '../menu_screens/attendance/attendance_tab_view/attendance_tab_view.dart';
import '../menu_screens/attendance/leave_cancellation/leave_cancellation_screen.dart';
import '../menu_screens/attendance/my_comp_off_screen/my_comp_off_screen.dart';
import '../menu_screens/attendance/my_outside_attendance/my_outside_attendance.dart';
import '../menu_screens/attendance/pending_attendance/pending_attendance_sync_screen.dart';
import '../menu_screens/attendance/team outside attendance/team_outside_attendance.dart';
import '../../custom_widgets/company_filter/select_multiple_company_screen.dart';
import 'package:hrms/screens/misc/my_team/tab_screen_my_team.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/me_menu_screen.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/address_screen/address_screen.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/branch_screen/branch_screen.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/change_password/change_password.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/org_menu_screen.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/org_structure/org_structure_screen.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/replace_authorization/auth_filter_list_screen.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/set_authorization/set_authorization_screen.dart';
import 'package:hrms/screens/menu_screens/skillsets/SkillSetsMenuScreen.dart';
import 'package:hrms/screens/menu_screens/attendance/add_manual_leave/add_manual_leave_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/attedance_summary_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_menu_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_balance_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_correction/attendance_correction_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_currection_request/attendance_currection_request.dart';import 'package:hrms/screens/menu_screens/me_menu_screen/feedback/feedback_screen.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/anonymous_feedback/anonymous_feedback_screen.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/OverTimeReq/over_time_req_list_screen.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/consolidate_overtime_report/consolidate_overtime_report_screen.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/daily_overtime_report/daily_overtime_report.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/my_overtime/my_overtime_list_screen.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/over_time_req_menu.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/overtime_report/overtime_report_screen.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/userwise_overtime/userwise_overtime.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/team_overtime_planning/team_overtime_planning_list_screen.dart';

import 'package:hrms/custom_widgets/user_filters/filter_user_screen.dart';
import 'package:hrms/screens/login_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/comp_off_auth/comp_off_auth.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave%20Auth/leave_authorization_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_screen.dart';
import 'package:hrms/screens/menu_screens/skillsets/skillSetsAuthorizationform/skill_sets_auth.dart';
import 'package:hrms/screens/menu_screens/skillsets/skillSetsForm/skillset.dart';
final Map<String, Widget Function(BuildContext)> appRoutes = {
  '/home': (context) => const LogInScreen(),
  '/me': (context) => const MeScreen(),
  '/organisation': (context) => const OrgMenuScreen(),
  '/attendanceMenu': (context) => const AttendanceMenuScreen(),
  AttendancesummaryRoute: (context) => const AttedanceSummaryScreen(showAppbar: true),
  '/leave': (context) => const LeaveScreen(),
  '/leave_authorization': (context) => const Leave_Authorization(),
  attendanceScreenRoute: (context) => const AttendanceScreen(showAppbar: true),
  teamAttendanceRoute: (context) => const MyTeamTabScreen(),
  myTeamMenuScreen: (context) => const MyTeamTabScreen(),
  FilterUserRoute: (context) => const FilterUserScreen(),
  leavebalanceRoute: (context) => const LeaveBalanceScreen(),
  branchRoute: (context) => const branch(),
  departmentRoute: (context) => const department(),
  designationRoute: (context) => const designation(),
  addressRoute: (context) => const AddressScreen(),
  skillSetsScreenRoute: (context) => const SkillSetsScreen(),
  skillSetsAuthForm: (context) => const SkillSetsAuthorizationForm(),
  skillSetsMenu: (context) => const SkillSetsMenuScreen(),
  myOutsideAttendanceRoute: (context) => const MyOutsideAttendance(),
  teamOutsideAttendanceRoute: (context) => const TeamOutsideAttendance(),
  moodTrackerMenu: (context) => const MoodTrackerMenuScreen(),
  mySentimentsScreen: (context) => const MySentimentsScreen(),
  selectMultipleCompanyRoute: (context) => const FilterMultipleCompany(),
  faceVerificationScreen: (context) => FaceVerificationList(),
  rolesMasterScreen: (context) => RolesMasterScreen(),
  setAuthRoute: (context) => const SetAuthorizationScreen(),
  authReplace: (context) => const AuthFilterListScreen(),
  changePasswordMaster: (context) => const ChangePasswordMaster(),
  userPermission: (context) => UserPermissionListScreen(),
  pendingAttendanceSyncRoute: (context) => const PendingAttendanceSync(),
  leaveCancellation: (context) => const LeaveCancellationScreen(),
  addManualLeaveRoute: (context) => const AddManualLeaveScreen(),
  attendanceTabMenu: (context) => const AttendanceTabViewScreen(),
  Overtimemenu: (context) => const OverTime_Menu(),
  Overtimereq: (context) => const OverTimeReqScreen(),
  myOvertimeRoute: (context) => const MyOvertimeScreen(),
  teamOvertimePlanningRoute: (context) => const TeamOvertimePlanningListScreen(),
  overtimeReport: (context) => const OvertimeReportScreen(),
  userwiseOvertime: (context) => const UserwiseOvertimeScreen(),
  consolidateOvertimeReport: (context) => const ConsolidateOvertimeReport(),
  dailyOvertimeReport: (context) => const DailyOvertimeReportScreen(),
  orgStructureScreen: (context) => const OrgStructureScreen(),
  anonymousFeedback: (context) => const AnonymousFeedback(),
  anonymousFeedbackList: (context) => const AnonymousFeedBackListScreen(),
  myCompensatoryOffScreenRoute: (context) => const MyCompOffScreen(),
  CompensatoryOffAuthScreenRoute: (context) => const CompensatoryOffAuthScreen(),
  attendanceCorrection: (context) => const AttendanceCorrectionScreen(),
  attendancecorrectionauthorizations: (context) => const AttendanceCorrectionReqScreen(),
  myShortLeave: (context) => const MyShortLeaveScreen(),
  shortAuthLeave: (context) => const ShortLeaveAuth(),
  shortAuthCancellation: (context) => const ShortLeaveCancellationScreen(),
  punchInOutForTdayRoute: (context) => const ManualUserListScreen(),
  orgAuthRoute: (context) => const SetOrgAuthorizationScreen(),
  myWfhScreenRoute: (context) => const MyWfhListScreen(),
  myWfhAuthScreenRoute: (context) => const WfhAuthScreen(),
  adminExtraDayAuthScreenRoute: (context) => const AdminExtraDayAuthScreen(),
  extraDayAuthScreenRoute: (context) => const ExtraDayAuthScreen(),
  adminCompOffAuthScreenRoute: (context) => const AdminCompOffAuthScreen(),
  adminAttendanceCorrectionAuthRoute: (context) => const AdminAttCAuthListScreen(),
  adminShortLeaveAuthRoute: (context) => const AdminShortLeaveAuthListScreen(),
  adminLeaveAuthScreenRoute: (context) => const AdminLeaveAuthScreen(),
  reporteeWiseShiftRoaster: (context) => const ReporteeShiftRoasterFilterScreen(),

};
