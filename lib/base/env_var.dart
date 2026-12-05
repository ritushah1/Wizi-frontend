import 'app_colors.dart';

const List<String> defaultFrequencies = [
  "Monthly",
  "Fortnightly",
  "Weekly",
];

const int orgAuthorizationTypeID = 1;

const int mehtaCompanyID = 28;

final Map<ProjectName, PayrollConfig> projectPayrollConfigs = {
  ProjectName.tankhwaPatra: PayrollConfig(
    payrollFrequencyType: defaultFrequencies,
    showPayrollFrequency: false,
  ),
  ProjectName.ecomark: PayrollConfig(
    payrollFrequencyType: defaultFrequencies,
    showPayrollFrequency: false,
  ),
  ProjectName.pih: PayrollConfig(
    payrollFrequencyType: defaultFrequencies,
    showPayrollFrequency: true,
  ),
  ProjectName.akarAuto: PayrollConfig(
    payrollFrequencyType: defaultFrequencies,
    showPayrollFrequency: false,
  ),
  ProjectName.mars: PayrollConfig(
    payrollFrequencyType: defaultFrequencies,
    showPayrollFrequency: false,
  ),
  ProjectName.rextoneIndustries: PayrollConfig(
    payrollFrequencyType: defaultFrequencies,
    showPayrollFrequency: false,
  ),
};
PayrollConfig get payrollConfig => projectPayrollConfigs[AppColors.projectName]!;

class PayrollConfig {
  final List<String> payrollFrequencyType;
  final bool showPayrollFrequency;

  const PayrollConfig({
    required this.payrollFrequencyType,
    required this.showPayrollFrequency,
  });
}

class AuthorizationMasterTypes {
  static const int leave = 1;
  static const int expense = 2;
  static const int overtime = 3;
  static const int resignation = 5;
  static const int employeeGatePass = 6;
  static const int attendanceCorrection = 7;
  static const int compensatoryOff = 8;
  static const int probationAssessment = 9;
  static const int statutoryDetail = 10;
  static const int tourAuthorization = 14;
  static const int visitAuthorization = 13;
}
