import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/models/dashboardteam_model.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../custom_widgets/misc/custom_button.dart';
import '../../../../../main.dart';
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'team_outside_attendance_filtter.dart';

class TeamUserFilter extends StatefulWidget {
  const TeamUserFilter({super.key});

  @override
  State<TeamUserFilter> createState() => _TeamUserFilterState();
}

class _TeamUserFilterState extends State<TeamUserFilter> {
  var startDate, endDate;
  var companyId;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  List<int?> userIds = [];
  final TextEditingController _userController = TextEditingController();
  var _selectedUser;
  List<dynamic>? userid;
  final List<Data> userList = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await loadUserData();
    });
  }

  loadUserData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? UserId = prefs.getString("userid");
      String url = AppColors.baseURL + "reportTo/v2/reportstowithoutchild";
      await Network().getuserListteam(url).then((resp) {
        if (resp.status == 200) {
          userList.clear();
          resp.data?.forEach((element) {
            if (element.userMasterID.toString() != UserId.toString()) userList.add(element);
          });

        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        }
      }).catchError((e) {
        customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          _user(),
          _getStartDateField(),
          _getEndDateField(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.01,
                  bottom: MediaQuery.of(context).size.height * 0.01,
                ),
                child: CustomButton(
                  onPressed: () async {
                    FocusScope.of(context).unfocus();
                    if (_userController.text == "" && _userController.text.isEmpty) {
                      customToast("Please select a user");
                      return; // Do not proceed further
                    }
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        startDate = startDateTime;
                        endDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);
                      });
                      Map data = {
                        'startDate': DateFormat('yyyy-MM-dd').format(startDateTime!),
                        'endDate': DateFormat('yyyy-MM-dd').format(endDate),
                        'userid': userIds,
                      };
                      Navigator.pop(context, data);
                    }
                  },
                  title: "    SUBMIT",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

// select user
  Widget _user() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _userController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          var data = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TeamEmpBox(),
              ));
          if (data != null) {
            TeamUsers mydata = data as TeamUsers;
            userIds = mydata.selectedIds;
            _userController.text = mydata.selectedUsers.join("\n");
          }
        },
        label: "Select User *",
        validator: (var args) {
          if (args == null || _selectedUser == "") {
            return 'This field is required';
          } else {
            return null;
          }
        },
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  DateTime? startDateTime;
  _getStartDateField() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: startDateController,
          readOnly: true,
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            DateTime? selectedDate = await showDatePicker(
              context: context,
              initialDate: startDateTime ?? DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2050),
            );

            if (selectedDate != null) {
              setState(() {
                startDateTime = selectedDate;
                endDateController.text = '';
                startDateController.text = DateFormat('dd-MM-yyyy').format(selectedDate);
              });
            }
          },
          label: "From Date *",
          hint: "From Date *",
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if (args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );

  _getEndDateField() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: endDateController,
          readOnly: true,
          onTap: () async {
            if (startDateTime != null) {
              FocusScope.of(context).requestFocus(FocusNode());
              DateTime? selectedDate = await showDatePicker(
                context: context,
                initialDate: startDateTime ?? DateTime.now(),
                firstDate: startDateTime ?? DateTime(2000),
                lastDate: DateTime(2050),
              );
              if (selectedDate != null) {
                setState(() {
                  endDateController.text = DateFormat('dd-MM-yyyy').format(selectedDate);
                });
              }
            } else {
              customToast("Please select start date");
            }
          },
          label: 'To Date *',
          hint: "To Date *",
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if (args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );
}
