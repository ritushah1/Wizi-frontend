// import 'dart:convert';
// import 'dart:io';
//
// import 'package:dropdown_search/dropdown_search.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:hrms/base/app_colors.dart';
// import 'package:hrms/base/common_methods.dart';
// import 'package:hrms/base/common_ui_methods.dart';
// import 'package:hrms/base/constants.dart';
// import 'package:hrms/base/session_expire_alert.dart';
// import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
// import 'package:hrms/custom_widgets/user_filters/multiple_user_filter.dart';
// import 'package:hrms/main.dart';
// import 'package:hrms/models/menu/master/master_manual_attendance_model/master_manual_attendance_model.dart'
//     as te;
// import 'package:hrms/network/network.dart';
// import 'package:hrms/responsive_ui/responsive_ui.dart';
// import 'package:intl/intl.dart';
// import '../../../../custom_widgets/custom_form_field.dart';
// import '../../../../models/company_branch_list_model.dart';
// import '../../../../models/gatepass_company_model.dart';
//
// import 'package:hrms/models/shift_data_model.dart' as se;
//
// import 'manual_attendance_post_filter_screen.dart';
//
// class ManualAttendanceScreen extends StatefulWidget {
//   const ManualAttendanceScreen({super.key});
//
//   @override
//   State<ManualAttendanceScreen> createState() => _ManualAttendanceScreenState();
// }
//
// class _ManualAttendanceScreenState extends State<ManualAttendanceScreen> {
//   final List<CompanyData> companyList = [];
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       setState(() {
//         _loading = true;
//       });
//       await _loadCompanyData();
//     });
//   }
//
//   _loadShiftData() async {
//     setState(() {
//       _loading = true;
//     });
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? userid = prefs.getString('userid');
//     var companyId = prefs.getInt("companyId");
//     String url = AppColors.BaseURL + getShiftsData;
//
//     Map req = {"page": "", "limit": "", paramCompanyMasterId: companyId};
//
//     await Network().getShiftsDataList(url, jsonEncode(req)).then((resp) {
//       if (resp.status == 200) {
//         shiftDataList.clear();
//         resp.data!.forEach((element) {
//           shiftDataList.add(element);
//         });
//         setState(() {
//           _loading = false;
//         });
//       } else if (resp.status == sessionTimeout) {
//         setState(() {
//           _loading = false;
//         });
//         SessionExpireAlert().show(context);
//       } else {
//         setState(() {
//           _loading = false;
//         });
//       }
//     }).catchError((e) {
//       if (mounted)
//         setState(() {
//           _loading = false;
//         });
//     });
//   }
//
//   List<te.Data> masterManualAttData = [];
//
//   getEmployeeAttendanceData() async {
//     setState(() {
//       _loading = true;
//     });
//
//     String url = AppColors.BaseURL + "mannualAttendance/v1/getAlldata";
//     Map req = {
//       "companyMasterID": _selectedCompany?.companyMasterID??'',
//       "branchMasterID": _selectedBranch?.branchMasterID??"",
//       "userMasterID": userIds ?? "",
//       "date": startDate,
//       "attendancetype": _selectedId,
//     };
//     print(_selectedId);
//     if (_selectedId == "1") req['shift'] = selectedShiftId;
//     await Network().masterManualApi(url: url, body: jsonEncode(req)).then((resp) {
//       if (resp.status == 200) {
//         masterManualAttData.clear();
//         resp.data!.forEach((element) {
//           masterManualAttData.add(element);
//         });
//         Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ManualPostFilterScreen(
//                   masterManualAttData: masterManualAttData,
//                   selectedBranchName: _selectedBranchName,
//                   startDate: startDate,
//                   attendanceType: _selectedId,
//                   companyId: _selectedCompany!.companyMasterID.toString()),
//             ));
//         setState(() {
//           _loading = false;
//         });
//       } else if (resp.status == sessionTimeout) {
//         setState(() {
//           _loading = false;
//         });
//         SessionExpireAlert().show(context);
//       } else {
//         setState(() {
//           _loading = false;
//         });
//       }
//     }).catchError((e) {
//       setState(() {
//         _loading = false;
//       });
//     });
//   }
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   List<se.Data> shiftDataList = [];
//
//   bool _loading = false;
//
//   CompanyData? _selectedCompany;
//   _BranchList() async {
//     setState(() {
//       _loading = true;
//     });
//     String url =
//         AppColors.BaseURL + "dropdown/v1/branchDropdown/${_selectedCompany!.companyMasterID}";
//
//     await Network().BranchList(url).then((resp) {
//       if (resp.isNotEmpty) {
//         branchs.clear();
//         for (var element in resp) {
//           branchs.add(element);
//         }
//       }
//       setState(() {
//         _loading = false;
//       });
//     }).catchError((e) {
//       if (mounted) customToast(e.toString());
//     });
//   }
//
//   _loadCompanyData() async {
//     var result = await checkConnectivity();
//     if (result) {
//       setState(() {
//         _loading = true;
//       });
//
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       int? companyId = prefs.getInt("companyId");
//
//       String url = AppColors.BaseURL + getCompanyGatePass;
//       Map req = {
//         paramCompanyMasterId: companyId,
//       };
//
//       await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
//         if (resp.status == 200) {
//           companyList.clear();
//
//           resp.data?.forEach((element) {
//             companyList.add(element);
//           });
//
//           setState(() {
//             _loading = false;
//           });
//         } else if (resp.status == sessionTimeout) {
//           setState(() {
//             _loading = false;
//           });
//           SessionExpireAlert().show(context);
//         } else {
//           setState(() {
//             _loading = false;
//           });
//           customToast(resp.message.toString());
//         }
//       }).catchError((e) {
//         debugPrint(e.toString());
//         if (mounted)
//           setState(() {
//             _loading = false;
//           });
//         if (mounted) customToast(e.toString());
//       });
//     } else {
//       connectionToast(context);
//     }
//   }
//
//   List<dynamic> statusName = [
//     "Present Absent",
//     "PunchInTime punchOutTime",
//   ];
//   var _selectedStatus;
//
// // select status
//   Widget _status() => Padding(
//         padding: setTextFormPaddingStyle(context),
//         child: DropdownButtonFormField(
//           style: setTeamTextStyle(context),
//           icon: Icon(Icons.arrow_drop_down),
//           iconSize: MediaQuery.of(context).size.width / 15,
//           decoration: InputDecoration(
//             labelText: "Attendance Type *",
//             labelStyle: setTitleStyle(context),
//             focusedBorder: OutlineInputBorder(
//               borderSide: BorderSide(
//                 color: AppColors.primaryColor,
//                 width: 1.5,
//               ),
//               borderRadius: BorderRadius.circular(12.0),
//             ),
//             filled: true,
//             fillColor: Colors.white,
//             border: OutlineInputBorder(
//               borderSide: const BorderSide(
//                 color: Colors.grey,
//                 width: 1.5,
//               ),
//               borderRadius: BorderRadius.circular(12.0),
//             ),
//             isDense: true,
//           ),
//           isExpanded: true,
//           validator: (var args) {
//             if (args == null || _selectedStatus == "") {
//               return 'This field is required';
//             } else {
//               return null;
//             }
//           },
//           value: _selectedStatus,
//           items: statusName.map((dynamic val) {
//             return DropdownMenuItem<String>(
//               value: val,
//               child: Text(val),
//             );
//           }).toList(),
//           onChanged: (newValue) {
//             print(newValue);
//             setState(() {
//               _selectedStatus = newValue.toString();
//               if (_selectedStatus == 'Present Absent') {
//                 _selectedId = "1";
//               } else if (_selectedStatus == 'PunchInTime punchOutTime') {
//                 _selectedId = "2";
//               }
//             });
//           },
//         ),
//       );
//   var _selectedId;
//   @override
//   Widget build(BuildContext context) {
//     double height = MediaQuery.of(context).size.height;
//     double width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Manual Attendance",
//           style: setAppBarStyle(context),
//         ),
//         centerTitle: true,
//         leadingWidth: MediaQuery.of(context).size.width * 0.10,
//         toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
//         iconTheme: IconThemeData(
//           size: responsiveUi().adjustWidth(width) * 0.060,
//           color: Colors.white,
//         ),
//       ),
//       body: Stack(
//         children: [
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                         vertical: MediaQuery.of(context).size.height * 0.01,
//                         horizontal: MediaQuery.of(context).size.width * 0.02,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         border: Border.all(color: AppColors.primaryColor),
//                         boxShadow: const [
//                           BoxShadow(
//                             color: Colors.black26,
//                             blurRadius: 8.0,
//                             offset: Offset(
//                               0.0,
//                               5.0,
//                             ),
//                           ),
//                         ],
//                         borderRadius: BorderRadius.circular(
//                           10,
//                         ),
//                       ),
//                       child: Form(
//                         key: _formKey,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           mainAxisSize: MainAxisSize.max,
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             _getDateField(startDateController, "Attendance Date *"),
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: _company(),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: _branch(),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: _user(),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: _status(),
//                             ),
//                             Visibility(
//                               visible: shiftDataList.isNotEmpty && _selectedId == "1",
//                               child: Column(
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: _getShiftDropdown(),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             SizedBox(
//                               height: 20,
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: KElevatedBtn(
//                                 btnText: "Submit",
//                                 onPressed: () async {
//                                   var result = await checkConnectivity();
//                                   if (result) {
//                                     if (_formKey.currentState!.validate()) {
//                                       await getEmployeeAttendanceData();
//                                     }
//                                   } else {
//                                     connectionToast(context);
//                                   }
//                                 },
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Visibility(visible: _loading, child: loadingProgressbar())
//         ],
//       ),
//     );
//   }
//
//   TextEditingController startDateController = TextEditingController();
//   var startDate;
//
//   _getDateField(TextEditingController controller, String hint) => Padding(
//         padding: setTextFormPaddingStyle(context),
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: KFormField(
//             controller: controller,
//             readOnly: true,
//             onTap: () async {
//               FocusScope.of(context).requestFocus(FocusNode());
//
//               showDatePicker(
//                 context: context,
//                 initialDate: DateTime.now(),
//                 firstDate: DateTime(2000),
//                 lastDate: DateTime(2050),
//               ).then((value) {
//                 if (value != null) {
//                   startDate = DateFormat('yyyy-MM-dd').format(value).toString();
//
//                   setState(() {
//                     controller.text = DateFormat('dd-MM-yyyy').format(value);
//                   });
//                   print("start date : ${startDate}");
//                 }
//               });
//             },
//             hint: hint,
//             suffix: Icon(
//               Icons.date_range,
//               size: MediaQuery.of(context).size.height * 0.025,
//             ),
//             validator: (args) {
//               if (args.toString().isEmpty) {
//                 return "This field is required";
//               } else {
//                 return null;
//               }
//             },
//           ),
//         ),
//       );
//
//   dynamic selectedShiftId;
//   var _selectedShift;
//   bool isBranchAssigned = true;
//
//   Widget _getShiftDropdown() {
//     return Visibility(
//       visible: true,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 10),
//         child: DropdownSearch<se.Data>(
//           enabled: isBranchAssigned,
//           selectedItem: _selectedShift,
//           popupProps: PopupProps.menu(
//             showSearchBox: true,
//             constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
//             searchFieldProps: TextFieldProps(
//               style: setTeamTextStyle(context),
//             ),
//           ),
//           dropdownButtonProps: DropdownButtonProps(
//             icon: Icon(Icons.arrow_drop_down),
//             iconSize: MediaQuery.of(context).size.width / 15,
//           ),
//           dropdownDecoratorProps: DropDownDecoratorProps(
//             baseStyle: setTeamTextStyle(context),
//             dropdownSearchDecoration: InputDecoration(
//                 labelText: "Select Shift *",
//                 labelStyle: setTitleStyle(context),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(
//                     color: AppColors.primaryColor,
//                     width: 1.5,
//                   ),
//                   borderRadius: BorderRadius.circular(
//                     12.0,
//                   ),
//                 ),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderSide: const BorderSide(
//                     color: Colors.grey,
//                     width: 1.5,
//                   ),
//                   borderRadius: BorderRadius.circular(
//                     12.0,
//                   ),
//                 ),
//                 isDense: true),
//           ),
//           onChanged: (var data) async {
//             setState(() {
//               _selectedShift = data;
//               selectedShiftId = data!.shiftID;
//             });
//           },
//           validator: (var args) {
//             if (args == null || _selectedShift == null) {
//               return 'This field is required';
//             } else {
//               return null;
//             }
//           },
//           itemAsString: (se.Data value) => "${value.shiftName}",
//           items: shiftDataList.map<se.Data>((var value) {
//             return value;
//           }).toList(),
//         ),
//       ),
//     );
//   }
//
//   CompanyBranchListModel? _selectedBranch;
//   var _selectedBranchName;
//   List<CompanyBranchListModel> branchs = [];
//   Widget _branch() => Padding(
//         padding: setTextFormPaddingStyle(context),
//         child: DropdownSearch<CompanyBranchListModel>(
//           selectedItem: _selectedBranch,
//           validator: (var args) {
//             if (args == null || args.toString().isEmpty) {
//               return 'This field is required';
//             } else {
//               return null;
//             }
//           },
//           dropdownButtonProps: DropdownButtonProps(
//             icon: Icon(Icons.arrow_drop_down),
//             iconSize: MediaQuery.of(context).size.width / 15,
//           ),
//           popupProps: PopupProps.menu(
//             showSearchBox: true,
//             constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
//           ),
//           dropdownDecoratorProps: DropDownDecoratorProps(
//             baseStyle: setTitleStyle(context),
//             dropdownSearchDecoration: InputDecoration(
//               labelText: "Select Branch *",
//               labelStyle: setTitleStyle(context),
//               errorStyle: setErrorTextStyle(context),
//               focusedBorder: OutlineInputBorder(
//                 borderSide: BorderSide(
//                   color: AppColors.primaryColor,
//                   width: 1.5,
//                 ),
//                 borderRadius: BorderRadius.circular(12.0),
//               ),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderSide: const BorderSide(
//                   color: Colors.grey,
//                   width: 1.5,
//                 ),
//                 borderRadius: BorderRadius.circular(12.0),
//               ),
//               isDense: true,
//             ),
//           ),
//           itemAsString: (CompanyBranchListModel? value) => "${value?.branchName}",
//           items: branchs,
//           onChanged: (val) async {
//             print(val!.branchMasterID);
//             setState(() {
//               userIds = [];
//               _userController.text = '';
//               _selectedBranch = val;
//               branchs.forEach((element) {
//                 if (_selectedBranch!.branchMasterID.toString() ==
//                     element.branchMasterID.toString()) {
//                   _selectedBranchName = element.branchName;
//                 }
//               });
//             });
//           },
//         ),
//       );
//
//   // select user
//   TextEditingController _userController = TextEditingController();
//   List<int?> userIds = [];
//
//   Widget _user() {
//     return Padding(
//       padding: setTextFormPaddingStyle(context),
//       child: KFormField(
//         controller: _userController,
//         readOnly: true,
//         maxLines: 4,
//         onTap: () async {
//           if (_selectedCompany == null) {
//             customToast("Please Select Company!");
//           } else {
//             var data = await Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MultipleUserFilter(
//                       cmpid: _selectedCompany == null?'': _selectedCompany?.companyMasterID.toString() ??'',
//                       branchIds:[_selectedBranch==null?null: _selectedBranch?.branchMasterID]),
//                 ));
//             if (data != null) {
//               MultipleUserData mydata = data as MultipleUserData;
//               userIds = mydata.selectedIds;
//               _userController.text = mydata.selectedUsers.join("\n");
//             }
//           }
//         },
//         label: "Select Employee",
//         suffix: Icon(
//           Icons.arrow_forward_ios,
//           size: MediaQuery.of(context).size.height * 0.025,
//         ),
//       ),
//     );
//   }
//
//   Widget _company() => Padding(
//         padding: setTextFormPaddingStyle(context),
//         child: DropdownSearch<CompanyData>(
//           validator: (var args) {
//             if (args == null || _selectedCompany == "") {
//               return 'This field is required';
//             } else {
//               return null;
//             }
//           },
//           selectedItem: _selectedCompany,
//           popupProps: PopupProps.menu(
//             showSearchBox: true,
//             constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
//           ),
//           dropdownButtonProps: DropdownButtonProps(
//             icon: Icon(Icons.arrow_drop_down),
//             iconSize: MediaQuery.of(context).size.width / 15,
//           ),
//           dropdownDecoratorProps: DropDownDecoratorProps(
//             baseStyle: setTitleStyle(context),
//             dropdownSearchDecoration: InputDecoration(
//               labelText: "Select Company *",
//               labelStyle: setTitleStyle(context),
//               errorStyle: setErrorTextStyle(context),
//               focusedBorder: OutlineInputBorder(
//                 borderSide: BorderSide(
//                   color: AppColors.primaryColor,
//                   width: 1.5,
//                 ),
//                 borderRadius: BorderRadius.circular(12.0),
//               ),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderSide: const BorderSide(
//                   color: Colors.grey,
//                   width: 1.5,
//                 ),
//                 borderRadius: BorderRadius.circular(12.0),
//               ),
//               isDense: true,
//             ),
//           ),
//           itemAsString: (CompanyData? value) => "${value?.companyName}",
//           items: companyList,
//           onChanged: (val) async {
//             setState(() {
//               userIds = [];
//               _userController.text = '';
//               _selectedCompany = val;
//               _selectedBranch = null;
//             });
//
//             var result = await checkConnectivity();
//             if (result) {
//               setState(() {
//                 _loading = true;
//               });
//               await _BranchList();
//               await _loadShiftData();
//             } else {
//               setState(() {
//                 _loading = false;
//               });
//               connectionToast(context);
//             }
//           },
//         ),
//       );
// }
