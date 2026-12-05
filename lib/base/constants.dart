import 'dart:ui';

// common values
int gpsFlag = 0;
int versionFlag = 0;
int deactiveCompanyFlag = 0;
bool isCheckPermissionCalled = false;
const String checkServiceTask = "checkServiceTask";
const String paramCreatedByIpValue = "194.233.67.136";
const String locationPermissionMsg =
    "The app collects location data to enable you to keep the track of your where abouts even when the app is closed or not in use.";
const String IosLocationPermissionMsg =
    "The app collects location data to enable you to keep the track of your where abouts.";
const String gpsEnableMsg = "Please enable your GPS!";
const String noMenuPermissionMsg = "You don't have enough permission. Please ask your admin to add Permission";

const Color halfDayColor = Color(0xFFf78325);
const Color leaveColor = Color(0xFFfc8ca5);
const Color weekOffColor = Color(0xFF3462f6);
const Color absentColor = Color(0xFFff3200);
const Color holidayColor = Color(0xFF5ab0de);
const Color presentColor = Color(0xFF28a745);
const Color lateComingColor = Color(0xFF7b68ee);
const Color earlyGoingColor = Color(0xFFffe83d);
const Color missPunchColor = Color(0xFF8104a0);
const Color shiftNameColor = Color(0xFF3d8f7e);
const Color penaltyWithDeductionColor = Color(0xFF7b68ee);
const Color penaltyWithoutDeductionColor = Color(0xFFffe83d);

//Sharedpreference Keys
const String prefVisitCheckIn = "isVisitCheckIn";
const String prefVisitCheckInId = "VisitCheckInId";
const String prefVisitCheckInTime = "VisitCheckInTime";
const String isFirstLaunch = "isFirstLaunch";

// Dropdown URLs
const String companyDropdownUrl = "dropdown/v1/companyDropdown";
const String allCompanyDropdownUrl = "dropdown/v1/allCompanyDropdown";
const String branchDropdownUrl = "dropdown/v1/branchDropdown/";
const String designationDropdownUrl = "dropdown/v1/designationDropdown/";
const String departmentDropdownUrl = "dropdown/v1/getDepartmentDropdown/";
const String allCompanyWiseUsersDropdownUrl = "dropdown/v1/usersDropdown";
const String divisionDropdownUrl = "dropdown/v1/divisionDropdown";
const String workingAreaDropdownUrl = "dropdown/v1/workingAreaDropdown";
const String roleDropdownUrl = "dropdown/v1/roleDropdown";
const String contractorDropdownUrl = "dropdown/v1/contractorDropdown";
const String meetingPlaceDropdownUrl = "dropdown/v1/meetingPlaceDropdown/";
const String penaltyDropdownUrl = "dropdown/v1/penaltyDropdown/";
const String ndaCategoryDropdownUrl = "dropdown/v1/ndaCategoryDropdown";
const String assetCategoryDropdownUrl = "dropdown/v1/assetCategoryDropdown/";
const String leaveTypesByUserDropdownUrl = "dropdown/v1/leaveTypesByUserDropdown";
const String ticketCategoryDropdownUrl = "dropdown/v1/ticketCategoryDropdown";
const String ticketSubCategoryDropdownUrl = "dropdown/v1/ticketSubCategoryDropdown";
const String customerIndustryDropdownUrl = "dropdown/v1/customerIndustryDropdown";
const String meetingPurposeDropdownUrl = "dropdown/v1/meetingPurposeDropdown";
const String checkListDropdownUrl = "dropdown/v1/checkListDropdown";
const String canteenDropdownUrl = "dropdown/v1/canteenDropdown";
const String goalDropdownUrl = "dropdown/v1/goalDropdown";
const String goalSettingDropdownUrl = "dropdown/v1/goalSettingDropdown";
const String companyWiseSkillCategoryDropdownUrl = "dropdown/v1/companyWiseSkillCategoryDropdown";
const String tourDropdownUrl = "dropdown/v1/tourDropdown";
const String authorizationedUserDropDownUrl = "dropdown/v1/authorizationedUserDropDown";
const String hrFieldsDropdownUrl = "dropdown/v1/hrFieldsDropdown";
const String allChildParentCompanyBiometricIntegrationDropdownUrl = "dropdown/v1/allChildParentCompanyBiometricIntegrationDropdown";

// Policy Dropdown URLs
const String attendancePolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/attendancePolicyBranchDepartmentDesignationWiseDropdown";
const String lateEarlyPolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/lateEarlyPolicyBranchDepartmentDesignationWiseDropdown";
const String salaryPolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/salaryPolicyBranchDepartmentDesignationWiseDropdown";
const String foodAllowancePolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/foodAllowancePolicyBranchDepartmentDesignationWiseDropdown";
const String weekoffPolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/weekoffeavePolicyBranchDepartmentDesignationWiseDropdown";
const String holidayPolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/holidayPolicyBranchDepartmentDesignationWiseDropdown";
const String shortLeavePolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/shortLeavePolicyBranchDepartmentDesignationWiseDropdown";
const String bonusPolicyBranchDepartmentDesignationWiseDropdownUrl = "dropdown/v1/bonusPolicyBranchDepartmentDesignationWiseDropdown";
const String attendanceBonusPolicyDropdownUrl = "attendanceBonusPolicy/v1/getBranchDepartmentDesignationWisePolicies";

// Auth Urls
const String loginUrl = 'auth/v1/mobilelogin';
const String multiUserLoginUrl = 'auth/v1/mobileMultiUserLogin';
const String sendForgotTwoFactorAuthOtpUrl = 'auth/v1/sendForgotTwoFactorAuthOtp';
const String mobileLoginTwoFactorAuthUrl = 'auth/v1/mobileLoginTwoFactorAuth';
//Attendance urls
const String getAttendanceLogUrl = "attendancetransaction/v1/getAttendanceLogsByTrnsactionId";
const String futureDateAttendance =
    "Note :- Attendance cannot be recorded for a future date. Please select a valid date.!";

//Product urls
String productByCompanyUrl = "product/v1/getbycompanyid";
String addProductUrl = "product/v1/add";
String deleteProductUrl = "product/v1/deletebyid";
String productStatusChangeUrl = "product/v1/statuschanges";
String updateProductUrl = "product/v1/updatebyid";
//Visit Purpose urls
String visitPurposeByCompanyUrl = "visitpurpose/v1/getbycompanyid";
String addVisitPurposeUrl = "visitpurpose/v1/add";
String deleteVisitPurposeUrl = "visitpurpose/v1/deletebyid";
String visitPruposeStatusChangeUrl = "visitpurpose/v1/statuschanges";
String updateVisitPurposeUrl = "visitpurpose/v1/updatebyid";
//Customer urls
String customerUrl = "customer/v1/getbycompanyid";
String deleteCustomerUrl = "customer/v1/deletebyid";
String customerStatusChangeUrl = "customer/v1/statuschanges";
String addCustomerUrl = "customer/v1/add";
String updateCustomerUrl = "customer/v1/updatebyid";

//Visit urls
String getVisitListUrl = "visit/v1/getVisitByUserID";
String getVisitCountUserWiseUrl = "visit/v1/getVisitCountUserWise";
String getUpcomingVisitCountUserWiseUrl = "visit/v1/getUpcomingVisitCountUserWise";
String getUpcomingVisitByUserIDUrl = "visit/v1/getUpcomingVisitByUserID";
String deleteVisitUrl = "visit/v1/deletebyid";

String getVisitCustomFielsUrl = "visitformcustomize/v1/getbycompanyid";
String addCustomVisitFieldsUrl = "visitformcustomizevalue/v1/addbulk";
String viewVisitAuthorizationByUserIdUrl = "visitAuthorization/v1/viewVisitAuthorizationByUserId";
String visitAuthorizationAcceptRejectUrl = "visitAuthorization/v1/visitAuthorizationacceptreject";

String getAdvanceUrl = "advancePayment/v1/getuserdata";
String getPenaltyUrl = "emppenalty/v1/getbyuserid";
String getDepositUrl = "deposit/v1/getDepositByUserId";

String getSalarySlipUrl = "salaryTrans/v2/getUserWiseSalarySlip";

String getVisitReportTypesUrl(String companyId) {
  return "visitReportMaster/v1/getbycompany/$companyId";
}

String getVisitReportCustomFieldsUrl = "visitReportCustomize/v1/getbycompanyid";
String addVisitReportUrl = "visitReportCustomizevalue/v1/bulkadd";

//country url
String getCountryUrl = "countrymaster/v1/getalldata";
String getStateUrl(String? countryId) => "statemaster/v1/getbycountryid/$countryId";
String getAllStateUrl = "statemaster/v1/getalldata";
String getAllCityUrl = "citymaster/v1/getalldata";
String getCityUrl(String? stateId) => "citymaster/v1/getbgetCityBystateIdyid/$stateId";
//Anouncement url
String getAnnouncementsUrl = "announcement/v1/getbyuserId";
//Tour urls
String getToursUrl = "toursMaster/v1/getbyuserid";
String addTourExpenseUrl = "toursMaster/v1/insert_data";
String updateTourExpenseUrl = "toursMaster/v1/update_data";
String tourStatusChangeUrl = "toursMaster/v1/status_change";
String deleteTourExpenseUrl(String tourId) {
  return "toursMaster/v1/delete_data/$tourId";
}

//Expense urls

String getExpenseCategoryUrl = "dropdown/v1/expenseCategoryDropdown";
String getExpenseHeadByCatUrl(String catId) {
  return "dropdown/v1/expenseHeadByCategoryDropdown/$catId";
}

String getExpensePriceRuleUrl(String id) {
  return "expenseprice/v1/getExpensePriceRuleByHeadid/$id";
}

//asset images
String assetProductImg = "assets/images/product.png";
String assetDeleteImg = "assets/images/delete.png";
String assetEditImg = "assets/images/edit.png";

//Leave Url
String getLeave = 'userleave/v1/getbyid/';
String updateLeaveUrl = "userleave/v1/update";
String deleteLeaveUrl = "userleave/v1/delete/";
String addNewLeaveUrl = "userleave/v2/bulk/add";

//Team Expense
String getByVersions = 'userExpense/v1/getbyversion';
String getSelectVisitor = "visitors/v1/getvisitorsByCompanyId/";
String getMeetingLocation = "dropdown/v1/meetingPlaceDropdown/";
String getEmployeeListApi = "companycontact/v1/getAllUsers";
String getCompanyGatePass = "dropdown/v1/companyDropdown";

String getaddGatePass = "gatePass/v1/add";
String getCompanyGatePassList = "gatePass/v1/getgatePasscompanyid";
String getUserGatePassList = "gatePass/v1/getgatePassuser";
String getUpdateInOut = "gatePass/v1/updatebyid1";
String getGatePassDelete = "gatePass/v1/deletebyid";
String getUpdateGatePass = "gatepass/v1/updatebyid";

//
String GatePassVisitorAdd = 'visitors/v1/add';

//birthday wish
String getbirthdaywish = "auth/v1/birthday";

//team attendance
String teamattendance = "reportTo/v1/reportstowithoutchilddatewise";

//authleavedatashow

String leaveDataShow = "leaveauthorizationRequest/v1/getAuthorizationRequestByReferanceId/";

String AttendanceSummary = "hrleavesmonthlytrans/v1/attendanceSummarybyuserid";
String visitBulk = "visitformcustomizevalue/v1/updatebulk";
String FamilydetailsAdd = "userfamily/v1/add";
String Educationdetails = "usereducation/v1/add";

String addDailyTask = "dailyTask/v2/add";
String deleteDailyTask = "dailyTask/v1/deletebyID";
String AllCompanyTask = "dailyTask/v1/getAllbyCompany";

String leaveauth = "leaveauthorizationRequest/v1/leaveAuthCriteria/";
String reportstourl = "reportto/v1/getbyid/";

String startingvehicleUsage = "vehicleUsage/v1/addStartingVehicleUsage";
String endingvehicleUsage = "vehicleUsage/v1/addEndingVehicleUsage";
String leaveBalance = "hrleavetypes/v1/getdatabyusercompany";

//chat url
String sendMessageUrl = "userchats/v1/postSendMessage";
String getUserWiseChatUrl = "userchats/v1/getuserWiseChat";
String getUserListUrl = "userchats/v2/getuserList";
String deleteChatUrl = "userchats/v1/postdeletechat";

// task api
String taskstage = "Tasks_Stages/v1/getalldata";
String addUserV2Task = "user_tasks/v2/add";
String updateuserTask = "user_tasks/v2/updateTask";
String getbyId = "user_tasks/v1/getbyID/";
String deleteTask = "user_tasks/v1/deleteTask";
String employeeattendanceStatus = "companycontact/v1/dashboardempstatus/";
const String getTaskCount = "user_tasks/v1/getTaskReport";

String viewreporturl = "visitReportCustomizevalue/v1/getbyid/";

String polyLineIcon = "assets/images/polyline.png";
String routeIcon = "assets/images/route.png";
String getCompany = 'dropdown/v1/branchDropdown/';
String getAssetCategory = 'assetcategory/v1/getbycompanyid';

String getSkillsets = 'monthlySkillsetsform/v1/getbyuserid';
String getAuthSkillSetsForm = 'monthlySkillsetsform/v1/getbyreporttoid';
String addSillSets = 'monthlySkillsetsform/v1/addSkillsetsAnswers';
String updateSkillSetAnswers = 'monthlySkillsetsform/v1/updateaSkillsetsAnswers';
String verifySkillSetsForm = 'monthlySkillsetsform/v1/verifySkillsetsAnswers';
//
String addLoanRequest = 'loanmaster/v1/addrequest';
String birthdayUrl = 'auth/v1/birthday';
String workAnniversaryUrl = 'auth/v1/anniversary';
String logoutUrl = 'auth/v1/userLogout';

String addAdvanceRequest = 'advancePayment/v1/addd';

//loan
String selfieEnable = "assets/images/selfie_enable.png";
String biometricsEnable = "assets/images/biometrics_enable.png";
String manualEnable = "assets/images/manual_enable.png";
String mobileEnable = "assets/images/mobile_enable.png";

String GatePassByID = "gatePass/v1/getbyid/";

String masterMenuPermissionUrl = 'auth/v1/finalcheckpermission/';
//Outside Attendance

String OutsideAttendanceDataUrl = "datewiseattendancepolicy/v1/getalldatabyid";
String AddOutsideAttendanceDataUrl = "datewiseattendancepolicy/v1/add";
String updateOutsideAttendanceDataUrl = "datewiseattendancepolicy/v1/updatebyid";
String deleteOutsideAttendanceUrl = "datewiseattendancepolicy/v1/deletebyid";

//penalty url
String deletepenaltyUrl = "emppenalty/v1/deletebyid";
String penaltyUrl = "emppenalty/v1/getalldata";
String editPenaltyUrl = "dropdown/v1/penaltyDropdown/";
String updateDataUrl = "emppenalty/v1/updatebyid";

//ticket url
String getTicketCategoryUrl = 'dropdown/v1/ticketCategoryDropdown?companyMasterID=';
String getTicketSubCategoryUrl = 'dropdown/v1/ticketSubCategoryDropdown?ticketCategoryId=';
String updateTicketUrl = 'ticket/v1/';
String addTicketUrl = 'ticket/v1';

//attendance url
String attendanceCorrectionUrl = "attendanceCorrection/v1/getAlldata/";

String adminCheckListUrl = "usercheckList/v1/listAdminCheckList";
String gatePassSheetUrl = "gatePass/v1/getgatePasscompanyid";

String sentimentAnalysisApi = "sentimentPunchIn/v1";
String mySentimentApi = "sentimentPunchIn/v1";
String getGatePassDashboard = "gatePass//v1/gatepassdashboard";

String addBranch = "branchmaster/v1/add";
String getBranchList = "branchmaster/v1/getAllBranchDataByCompanyId";
String getEditBranchDetail = "branchmaster/v1/getbyid/";
String getBranchSheet = "branchmaster/v1/getAllBranchDataByCompanyId";
String getCompanySheet = "companymaster/v1/getCompanyByParentCompany";

String getDepartmentList = "department/v1/getDepartmentcompanyid";
String getDepartmentSheet = "department/v1/getDepartmentcompanyid";
String getDesignationSheet = "designation/v1/getDesignationcompanyid/";

String holidayPolicyList = "holidayspolicy/v1/getalldata";
String deleteHolidayPolicy = "holidayspolicy/v1/deletebyid";

String getAttendanceReportList = "report/v1/leaveReport";
String pmsPolicyUrl = "pmsPolicy/v1";
String preBoardingFormUrl = "preboarding/v1/getPreboardingMaster";
String biometricSerialNumberUrl = "biometricintegration/v1/getbycomp";
String getHrPreBoardingSheet = "preboarding/v1/getbycompanyid/";

String employeeGatePassUrl = "employeeGatepass/v1";
String employeeGatePassUpdateUrl = "employeeGatepass/v1/update";
String addEmployeeGatePassUpdateUrl = "employeeGatepass/v1";
String addMyEmployeeGatePassUpdateUrl = "employeeGatepass/addmygatepass";
String editEmployeeGatePassUpdateUrl = "employeeGatepass/v1/";
String editMyEmployeeGatePassUpdateUrl = "employeeGatepass/updatebyid/";
String deleteEmployeeGatePassUpdateUrl = "employeeGatepass/v1/";
const int error = 400;

//Master Working location
String workingLocationUrl = "dropdown/v1/workinglocationDropdown";
String workingLocationStatusChangeUrl = "workingLocation/v1/statuschange";
String addLocationUrl = "workingLocation/v1/add";
String editLocationUrl = "workingLocation/v1/getbyid/";
String editLocationDataUrl = "workingLocation/v1/updatebyid";
String deleteLocationDataUrl = "workingLocation/v1/deletebyid";

//Set AUthorization
String authDataUrl = "AuthorizationDetails/v1/getalldata";
String deleteAuthDataUrl = "AuthorizationDetails/v1/deletebyid";
String authCriteriaListUrl = "authorizationCriteriaMasterRoutes/v1/getalldata";
String authMasterListUrl = "authorizationmaster/v1/getalldata";
String addAuthorizationUrl = "AuthorizationDetails/v1/add";
String updateAuthorizationUrl = "AuthorizationDetails/v1/updatebyid";
String getAuthDetailUrl = "AuthorizationDetails/v1/getbyid/";
String authSheetUrl = "AuthorizationDetails/v1/getalldata";

String authListUrl = "AuthorizationDetails/v1/getAuthList";
String replaceAuthListUrl = "AuthorizationDetails/v1/replaceAuth";

String addCustomFieldsUrl = "visitformcustomize/v1/add";
String deleteCustomFieldsUrl = "visitformcustomize/v1/deletebyid";
String editCustomFieldsDataUrl = "visitformcustomize/v1/getbyid/";
String editCustomFieldsUrl = "visitformcustomize/v1/updatebyid";
String logsAttendanceData = "attendancetransaction/v1/getAttendanceLogsByTrnsactionId/";

//Visit Report Master
String visitReportMasterUrl = "visitReportMaster/v1/getalldatabycompanyid";
String visitStatusChangeUrl = "visitReportMaster/v1/statuschanges";
String addMasterVisitReportUrl = "visitReportMaster/v1/add";
String updateMasterVisitReportUrl = "visitReportMaster/v1/updatebyid";
String deleteMaterVisitReportUrl = "visitReportMaster/v1/deletebyid";

//Visit Report Customize
String addEditVisitReportUrl = "visitReportCustomize/v1/add";
String editVisitReportUrl = "visitReportCustomize/v1/getbyid/";
String editVisitReportDataUrl = "visitReportCustomize/v1/updatebyid";
String deleteVisitReportDataUrl = "visitReportCustomize/v1/deletebyid";

String getBiometricsSerialNos = "biometricintegration/v1/getbycomp";
String getPendingBiometricSyncList = "biometric/v1/pendingbiometricsync";

String getMyIncomeTaxRegime = "employeeTaxRegime/v1/getByUserId";
String getFinancialYear = "employeeDeclaration/v1/getFinancialYear";
String addRegime = "employeeTaxRegime/v1/add";

//Employee Tax Regime
String getEmployeeTaxRegime = "employeeTaxRegime/v1/getlist";
String getUsersByYear = "employeeTaxRegime/v1/getnonRegimeUserlist";
String addEmployeeRegime = "employeeTaxRegime/v1/add";
String getEmployeeRegimeDetail = "employeeTaxRegime/v1/getbyid/";
String updateDeleteEmployeeRegimeDetail = "employeeTaxRegime/v1/";
String employeeRegimeSheet = "employeeTaxRegime/v1/getlist";
String getOptionalLeaveUrl = "userleave/v1/getOptionalLeaveByUserId";

String autoMailUrl = "autoMailSetup/v1/listData";
String addAutoMailUrl = "autoMailSetup/v1/addData";
String editAutoMailUrl = "autoMailSetup/v1/updateData/";

String loanReportSheetUrl = "report/v1/loanreportData";
String shiftWiseAttendanceCountUrl = "report/v1/shiftwiseattendancecount";

String attendanceBonusPolicyUrl = "attendanceBonusPolicy/v1/listdata";
String addAttendanceBonusPolicyUrl = "attendanceBonusPolicy/v1/add";
String editAttendanceBonusPolicyUrl = "attendanceBonusPolicy/v1/editdata/";
String deleteAttendanceBonusPolicyUrl = "attendanceBonusPolicy/v1/deletedata/";
String changeStatusAttendanceBonusPolicyUrl = "attendanceBonusPolicy/v1/poststatuschange";
String expensePayHeadUrl = "expenseprice/v1/getbyheadid/";
String taskStageUrl = "Tasks_Stages/v1/getalldata";

String advancePaymentUrl = "advancePayment/v2/getcompanydata";
String deleteAdvancePaymentUrl = "advancePayment/v1/delete/";

String loanUrl = "loanmaster/v1/getLoanByCompanyId";
String deleteLoanUrl = "loanmaster/v1/delete";
String editLoanUrl = "loanmaster/v1/getbyid/";

String uniformUrl = "uniform/v1/getUniformDataByUserMasterID/";
String deleteUniformUrl = "uniform/v1/deleteUniformData/";

String resignationProgressUrl = "resignProcess/v1/getAllresignProcess";
String addResignationProgressUrl = "resignProcess/v1/addresignProcess";

String resignationUrl = "resignation/v1/getResignationByUserId/";
String userDetailUrl = "empJoining/v1/getbyuserid/";
String addResignationProcessUrl = "resignProcess/v1/addresignProcess";
String resignationTaskUrl = "resignTaskAssign/v1/getAllresigntaskAssign";
String resignationUserUrl = "resignation/v1/resignationAuthorizeduser";
String biometricStatusUrl = "/bioMetricStatus";
String setBiometricDataUrl = "biometricintegration/v1/getbycomp";
String deleteBiometricUserUrl = "biometricUser/v1/deletebiometric";
String updateBiometricUserUrl = "biometricUser/v1/update";
