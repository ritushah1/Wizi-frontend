// import 'dart:convert';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:hrms/base/app_colors.dart';
// import 'package:hrms/base/common_methods.dart';
// import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
// import 'package:hrms/custom_widgets/custom_form_field.dart';
// import 'package:hrms/main.dart';
// import 'package:hrms/models/menu/master/master_manual_attendance_model/master_manual_attendance_model.dart'
//     as te;
// import 'package:hrms/network/network.dart';
// import 'package:hrms/responsive_ui/responsive_ui.dart';
// import 'package:intl/intl.dart';
//
// class ManualPostFilterScreen extends StatefulWidget {
//   final List<te.Data> masterManualAttData;
//   final String selectedBranchName;
//   final String startDate;
//   final String companyId;
//   final String attendanceType;
//   const ManualPostFilterScreen({
//     super.key,
//     required this.masterManualAttData,
//     required this.selectedBranchName,
//     required this.startDate,
//     required this.companyId,
//     required this.attendanceType,
//   });
//
//   @override
//   State<ManualPostFilterScreen> createState() => _ManualPostFilterScreenState();
// }
//
// class _ManualPostFilterScreenState extends State<ManualPostFilterScreen> {
//   bool _loading = false;
//   bool isDateTimeInDesiredFormat(String inputDateTimeString) {
//     // Define the desired output format
//     DateFormat outputFormat = DateFormat("yyyy-MM-dd'T'HH:mm");
//
//     try {
//       DateTime parsedDateTime = outputFormat.parse(inputDateTimeString);
//       return true;
//     } catch (FormatException) {
//       return false;
//     }
//   }
//
//   Future<void> submitValidateShift() async {
//     var result = await checkConnectivity();
//     if (result) {
//       setState(() {
//         _loading = true;
//       });
//
//       String url = AppColors.BaseURL + "mannualAttendance/v1/addmanualAttendance";
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       List demo = [];
//       String usId = await prefs.getString('userid')!;
//       widget.masterManualAttData.forEach((element) {
//         if (element.isEdited || element.isEditedInTime || element.isEditedOutTime) {
//           String shiftInTime = "";
//           String shiftOutTime = "";
//           String AttendanceType = "";
//           if (widget.attendanceType == "1") {
//             AttendanceType = element.selectedStatus == "Present"
//                 ? "1"
//                 : element.selectedStatus == "Absent"
//                     ? "0"
//                     : "0.5";
//             if (element.selectedStatus == "Present") {
//               shiftInTime = "${element.attendanceDate} ${element.shiftIntime}";
//               shiftOutTime = "${element.attendanceDate} ${element.shiftoutTime}";
//             } else if (element.selectedStatus == "Half Day") {
//               shiftInTime = "${element.attendanceDate} ${element.shiftIntime}";
//               shiftOutTime = "${element.attendanceDate} ${element.halfday}";
//             }
//           } else {
//             AttendanceType = element.present ?? "";
//             if (element.isEditedInTime || element.isEditedOutTime) {
//               if (element.editedPunchInTime.trim().isNotEmpty) {
//                 // Parse the input string into a DateTime object
//                 if (!isDateTimeInDesiredFormat(element.editedPunchInTime)) {
//                   DateTime inputDateTime =
//                       DateFormat("dd-MM-yyyy hh:mm a").parse(element.editedPunchInTime);
//
//                   // Format the DateTime object into the desired format
//                   String formattedDateTime = DateFormat("yyyy-MM-dd'T'HH:mm").format(inputDateTime);
//
//                   print("Formatted DateTime: $formattedDateTime");
//
//                   element.editedPunchInTime = formattedDateTime;
//                 }
//                 shiftInTime = element.editedPunchInTime;
//               } else {
//                 // Parse the input string into a DateTime object
//                 DateTime inputDateTime =
//                     DateFormat("M/d/yyyy, h:mm:ss a").parse(element.punchInTime!);
//
//                 // Format the DateTime object into the desired format
//                 String formattedDateTime = DateFormat("yyyy-MM-dd'T'HH:mm").format(inputDateTime);
//
//                 print("Formatted DateTime: $formattedDateTime");
//                 shiftInTime = formattedDateTime;
//               }
//               if (element.editedPunchOutTime.trim().isNotEmpty) {
//                 // Parse the input string into a DateTime object
//                 if (!isDateTimeInDesiredFormat(element.editedPunchOutTime)) {
//                   DateTime inputDateTime =
//                       DateFormat("dd-MM-yyyy hh:mm a").parse(element.editedPunchOutTime);
//
//                   // Format the DateTime object into the desired format
//                   String formattedDateTime = DateFormat("yyyy-MM-dd'T'HH:mm").format(inputDateTime);
//
//                   print("Formatted DateTime: $formattedDateTime");
//
//                   element.editedPunchOutTime = formattedDateTime;
//                 }
//                 shiftOutTime = element.editedPunchOutTime;
//               } else {
//                 // print('${element.punchOutTime} eeeeeeeeeeeeee');
//                 if (element.punchOutTime.toString().trim().isNotEmpty) {
//                   // Parse the input string into a DateTime object
//                   DateTime inputDateTime =
//                       DateFormat("M/d/yyyy, h:mm:ss a").parse(element.punchOutTime!);
//
//                   // Format the DateTime object into the desired format
//                   String formattedDateTime = DateFormat("yyyy-MM-dd'T'HH:mm").format(inputDateTime);
//
//                   print("Formatted DateTime: $formattedDateTime");
//                   shiftOutTime = formattedDateTime;
//                 }
//               }
//             }
//           }
//           demo.add(
//             {
//               "attendanceTransid": element.attendanceTransid,
//               "Name": element.name,
//               "Userid": element.userid,
//               "attendance_date": element.attendanceDate,
//               "punchInTime": element.punchInTime,
//               "punchOutTime": element.punchOutTime,
//               "present": element.present,
//               "Shift": element.shift,
//               "ShiftHalfdayHrs": element.shiftHalfdayHrs,
//               "Shifthrs": element.shifthrs,
//               "ShiftIntime": element.shiftIntime,
//               "ShiftoutTime": element.shiftoutTime,
//               "halfday": element.halfday,
//               "department": element.department,
//               "branch": element.branch,
//               "designation": element.designation,
//               "Attendance_Verify": element.attendanceVerify,
//               "punchin": shiftInTime,
//               "punchout": shiftOutTime,
//               "attendanceType": AttendanceType,
//               "updateBy": usId,
//               "createBy": usId
//             },
//           );
//         }
//       });
//       Map req = {
//         "attendanceType": widget.attendanceType,
//         "finaldataarray": demo,
//         "companyMasterID": widget.companyId,
//       };
//
//
//
//       await Network().changeMasterStatus(url: url, body: jsonEncode(req)).then((resp) async {
//         if (resp.status == 200) {
//           Navigator.pop(context);
//         }
//         customToast(resp.message.toString());
//         if (mounted)
//           setState(() {
//             _loading = false;
//           });
//       }).catchError((e) {
//         if (mounted)
//           setState(() {
//             _loading = false;
//           });
//         if (mounted) customToast("Error : ${e.toString()}");
//       });
//     } else {
//       if (mounted)
//         setState(() {
//           _loading = false;
//         });
//
//       connectionToast(context);
//     }
//   }
//
//   @override
//   void initState() {
//     widget.masterManualAttData.forEach((element) {
//       String temp = element.present ?? "";
//       String AttendanceType = temp == "1"
//           ? "Present"
//           : temp == "0" || temp.isEmpty
//               ? "Absent"
//               : "Half Day";
//       element.selectedStatus = AttendanceType;
//     });
//     super.initState();
//   }
//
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
//         alignment: Alignment.center,
//         children: [
//           SingleChildScrollView(
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Container(
//                       decoration: BoxDecoration(
//                           color: Colors.amber.shade300, borderRadius: BorderRadius.circular(10)),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Text(
//                                   "Branch Name : ",
//                                   style: setTitleStyle(context).copyWith(
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   "${widget.selectedBranchName}",
//                                   style: setTitleStyle(context)
//                                       .copyWith(color: Colors.white, fontWeight: FontWeight.w800),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   "Date : ",
//                                   style: setTitleStyle(context).copyWith(
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   "${widget.startDate}",
//                                   style: setTitleStyle(context)
//                                       .copyWith(color: Colors.white, fontWeight: FontWeight.w800),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       )),
//                 ),
//                 ListView.builder(
//                   physics: NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   itemCount: widget.masterManualAttData.length,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Card(
//                           child: Column(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 CircleAvatar(
//                                   radius: 15,
//                                   backgroundColor: Colors.grey.shade400,
//                                   child: Text(
//                                     "${index + 1}",
//                                     style: setTitleStyle(context).copyWith(color: Colors.white),
//                                   ),
//                                 ),
//                                 Flexible(
//                                   child: Text(widget.masterManualAttData[index].name!),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           if (widget.attendanceType == "2")
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                               children: [
//                                 Flexible(
//                                   child: Padding(
//                                       padding: const EdgeInsets.all(8.0),
//                                       child: Padding(
//                                         padding: setTextFormPaddingStyle(context),
//                                         child: TextFormField(
//                                           readOnly: true,
//                                           style: TextStyle(fontSize: 10.0),
//                                           decoration: InputDecoration(
//                                               alignLabelWithHint: true,
//                                               labelText: 'PunchInTime',
//                                               labelStyle: setTitleStyle(context),
//                                               hintText: "-:-",
//                                               focusedBorder: OutlineInputBorder(
//                                                 borderSide: const BorderSide(
//                                                   color: AppColors.primaryColor,
//                                                   width: 1.5,
//                                                 ),
//                                                 borderRadius: BorderRadius.circular(
//                                                   12.0,
//                                                 ),
//                                               ),
//                                               // hintText: 'Mobile Number',
//                                               filled: true,
//                                               fillColor: Colors.white,
//                                               border: OutlineInputBorder(
//                                                 borderSide: const BorderSide(
//                                                   color: Colors.grey,
//                                                   width: 1.5,
//                                                 ),
//                                                 borderRadius: BorderRadius.circular(
//                                                   12.0,
//                                                 ),
//                                               ),
//                                               errorStyle: setErrorTextStyle(context),
//                                               suffixIconConstraints: BoxConstraints(
//                                                 minWidth: MediaQuery.of(context).size.width / 12,
//                                               )),
//                                           controller: TextEditingController(
//                                               text: widget.masterManualAttData[index]
//                                                       .editedPunchInTime.isEmpty
//                                                   ? widget.masterManualAttData[index].punchInTime ==
//                                                           null
//                                                       ? ""
//                                                       : FilterDisplay(
//                                                           widget.masterManualAttData[index]
//                                                               .punchInTime!,
//                                                         )
//                                                   : widget.masterManualAttData[index]
//                                                       .editedPunchInTime),
//                                           onTap: () async {
//                                             FocusScope.of(context).requestFocus(FocusNode());
//                                             showDatePicker(
//                                               context: context,
//                                               initialDate: DateTime.now(),
//                                               firstDate: DateTime.now(),
//                                               lastDate: DateTime.now(),
//                                             ).then((value) {
//                                               if (value != null) {
//                                                 inTimePicker(value, index, inTime: true);
//                                               }
//                                             });
//                                           },
//                                           validator: (args) {
//                                             if (args.toString().isEmpty) {
//                                               return "This field is required";
//                                             } else {
//                                               return null;
//                                             }
//                                           },
//                                         ),
//                                       )),
//                                 ),
//                                 Flexible(
//                                   child: Padding(
//                                       padding: const EdgeInsets.all(8.0),
//                                       child: Padding(
//                                         padding: setTextFormPaddingStyle(context),
//                                         child: TextFormField(
//                                           readOnly: true,
//                                           controller: TextEditingController(
//                                               text: widget.masterManualAttData[index]
//                                                       .editedPunchOutTime.isEmpty
//                                                   ? widget.masterManualAttData[index]
//                                                               .punchOutTime ==
//                                                           null
//                                                       ? ""
//                                                       : FilterDisplay(
//                                                           widget.masterManualAttData[index]
//                                                               .punchOutTime!,
//                                                         )
//                                                   : widget.masterManualAttData[index]
//                                                       .editedPunchOutTime),
//                                           style: TextStyle(fontSize: 10.0),
//                                           decoration: InputDecoration(
//                                               alignLabelWithHint: true,
//                                               labelText: 'PunchOutTime',
//                                               labelStyle: setTitleStyle(context),
//                                               hintText: "-:-",
//                                               focusedBorder: OutlineInputBorder(
//                                                 borderSide: const BorderSide(
//                                                   color: AppColors.primaryColor,
//                                                   width: 1.5,
//                                                 ),
//                                                 borderRadius: BorderRadius.circular(
//                                                   12.0,
//                                                 ),
//                                               ),
//                                               // hintText: 'Mobile Number',
//                                               filled: true,
//                                               fillColor: Colors.white,
//                                               border: OutlineInputBorder(
//                                                 borderSide: const BorderSide(
//                                                   color: Colors.grey,
//                                                   width: 1.5,
//                                                 ),
//                                                 borderRadius: BorderRadius.circular(
//                                                   12.0,
//                                                 ),
//                                               ),
//                                               errorStyle: setErrorTextStyle(context),
//                                               suffixIconConstraints: BoxConstraints(
//                                                 minWidth: MediaQuery.of(context).size.width / 12,
//                                               )),
//                                           onTap: () async {
//                                             FocusScope.of(context).requestFocus(FocusNode());
//                                             showDatePicker(
//                                               context: context,
//                                               initialDate: DateTime.now(),
//                                               firstDate: DateTime.now(),
//                                               lastDate: DateTime.now().add(Duration(days: 1)),
//                                             ).then((value) {
//                                               if (value != null) {
//                                                 inTimePicker(value, index);
//                                               }
//                                             });
//                                           },
//                                           validator: (args) {
//                                             if (args.toString().isEmpty) {
//                                               return "This field is required";
//                                             } else {
//                                               return null;
//                                             }
//                                           },
//                                         ),
//                                       )),
//                                 ),
//                               ],
//                             ),
//                           if (widget.attendanceType == "1")
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: _status(widget.masterManualAttData[index]),
//                             ),
//                         ],
//                       )),
//                     );
//                   },
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Container(
//                       height: 50,
//                       width: width,
//                       child: KElevatedBtn(
//                         onPressed: () async {
//                           var result = await checkConnectivity();
//                           if (result) {
//                             await submitValidateShift();
//                           } else {
//                             connectionToast(context);
//                           }
//                         },
//                         btnText: "Submit",
//                       ),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//           Visibility(
//               visible: _loading,
//               child: Positioned.fill(
//                   child: Align(
//                       alignment: Alignment.center,
//                       child: Center(child: CircularProgressIndicator()))))
//         ],
//       ),
//     );
//   }
//
//   List<String> statusName = ["Present", "Absent", "Half Day"];
//
//   var _selectedStatus = "";
//
//   Widget _status(te.Data master) => Padding(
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
//           value: master.selectedStatus,
//           items: statusName.map((dynamic val) {
//             return DropdownMenuItem<String>(
//               value: val,
//               child: Text(val),
//             );
//           }).toList(),
//           onChanged: (newValue) {
//             String temp = master.present ?? "";
//             String AttendanceType = temp == "1"
//                 ? "Present"
//                 : temp == "0" || temp.isEmpty
//                     ? "Absent"
//                     : "Half Day";
//             print(AttendanceType);
//             if (AttendanceType != newValue.toString()) {
//               setState(() {
//                 master.selectedStatus = newValue.toString();
//                 master.isEdited = true;
//               });
//               print("edited");
//             } else {
//               setState(() {
//                 master.selectedStatus = newValue.toString();
//                 master.isEdited = false;
//               });
//               print("false");
//             }
//           },
//         ),
//       );
//   String FilterDisplay(String value) {
//     if (value.toString().trim().isEmpty) {
//       return '';
//     }
//     DateTime dateTime = DateFormat('M/d/yyyy, h:mm:ss a').parse(value);
//
//     // Format the DateTime object into the desired string format
//     String formattedString = DateFormat('dd-MM-yyyy hh:mm a').format(dateTime);
//
//     return formattedString;
//   }
//
//   inTimePicker(DateTime dateTimeValue, int index, {bool inTime = false}) {
//     showTimePicker(context: context, initialTime: TimeOfDay.now()).then((value) {
//       if (value != null) {
//         if (mounted)
//           setState(() {
//             String? passTime = DateFormat("hh:mm a").format(DateTime(DateTime.now().year,
//                     DateTime.now().month, DateTime.now().day, value.hour, value.minute)
//                 .toLocal());
//
//             if (inTime) {
//               // String startDate = '';
//               // if(widget.masterManualAttData[index].editedPunchInTime.isNotEmpty){
//               //   if (endDt!.isBefore(startDt!)) {
//               //     customToast("Punch in date must be prior then out date");
//               //   } else if (startDt!.isAfter(endDt!)) {
//               //     customToast("Punch in date must be prior then out date");
//               //   }
//               // }
//
//               String editTime = "${DateFormat('dd-MM-yyyy').format(dateTimeValue)} $passTime";
//               if (widget.masterManualAttData[index].punchInTime != editTime) {
//                 widget.masterManualAttData[index].isEditedInTime = true;
//                 widget.masterManualAttData[index].editedPunchInTime = editTime;
//               } else {
//                 widget.masterManualAttData[index].isEditedInTime = false;
//                 widget.masterManualAttData[index].editedPunchInTime = editTime;
//               }
//               print("object $editTime");
//             } else {
//               String editTime = "${DateFormat('dd-MM-yyyy').format(dateTimeValue)} $passTime";
//               if (widget.masterManualAttData[index].punchOutTime != editTime) {
//                 widget.masterManualAttData[index].isEditedOutTime = true;
//                 widget.masterManualAttData[index].editedPunchOutTime = editTime;
//               } else {
//                 widget.masterManualAttData[index].isEditedOutTime = false;
//                 widget.masterManualAttData[index].editedPunchOutTime = editTime;
//               }
//               print("object out $editTime");
//             }
//           });
//       }
//     });
//   }
// }
