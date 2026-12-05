import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/custom_form_field.dart';
import '../../../../main.dart';
import '../../../../models/menu/check list/checklist/GetDesignationModel.dart' as te;
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';

class EmpAddDesignation extends StatefulWidget {
  final int? empId;
  final int? comId;
  const EmpAddDesignation({super.key, this.empId, this.comId});

  @override
  State<EmpAddDesignation> createState() => _EmpAddDesignationState();
}

class _EmpAddDesignationState extends State<EmpAddDesignation> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = true;
  String? userSkillCategory;
  te.Designation? _selectedDesignation;
  List<te.Designation> designationList = [];
  TextEditingController applicableDateController = TextEditingController();
  String? applicableDate = DateFormat('yyyy-MM-dd').format(DateTime.now()), assignDate;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadUserDetails();
      await _loadData();
    });
  }

  Future<void> _loadUserDetails() async {
    try {
      String url = "${AppColors.baseURL}companycontact/v1/getbyid/${widget.empId}";

      final resp = await Network().getProfileData(url);

      if (resp.status == 200) {
        userSkillCategory = resp.data?.skillCategory;
      }
    } catch (e) {
      debugPrint(e.toString());
      setState(() {
        _loading = false;
      });
    }
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}designation/v1/getDesignationBySkillCategory";
      Map req = {
        "companyMasterID": widget.comId,
      };
      if (userSkillCategory != null) {
        req["skillCategoryId"] = userSkillCategory;
      }
      await Network().getdesignation(url).then((resp) async {
        if (resp.status == 200) {
          designationList.clear();
          resp.data?.forEach((element) {
            designationList.add(element);
          });
          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          if (mounted) customToast(e.toString());
        }
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  _addApiCall() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userid = prefs.getString("userid");

      String url;
      url = AppColors.baseURL + "empdesignation/v1/add";
      Map req = {
        "userMasterID": widget.empId != null ? widget.empId : userid,
        "designationID": _selectedDesignation!.designationId,
        "applicableDate": applicableDateController.text,
        "createBy": userid
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          Navigator.pop(context, true);
          setState(() {
            _loading = false;
          });
          customToast(resp.message.toString());
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          customToast(resp.message.toString());
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.empId != null ? 'Assign Designation' : "Add Designation",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.check,
            isLoading: _loading,
            onTap: () async {
              FocusScope.of(context).unfocus();
              if (_formKey.currentState!.validate()) {
                await _addApiCall();
              } else {
                customToast('Please fill in all the required fields');
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    SizedBox(height: height * 0.02),
                    _selectDesignationList(),
                    SizedBox(height: height * 0.02),
                    _getDateField(),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
              visible: _loading,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.8,
                width: MediaQuery.of(context).size.width,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ))
        ],
      ),
    );
  }

  //Select Designation
  Widget _selectDesignationList() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
          child: DropdownSearch<te.Designation>(
            validator: (te.Designation? value) {
              if (value == "" || value == null) {
                return 'This field is required';
              } else {
                return null;
              }
            },
            selectedItem: _selectedDesignation,
            popupProps: PopupProps.menu(
              showSearchBox: true,
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: MediaQuery.of(context).size.width / 15,
            ),
            dropdownDecoratorProps: DropDownDecoratorProps(
              baseStyle: setTitleStyle(context),
              dropdownSearchDecoration: InputDecoration(
                labelText: "Select Designation *",
                labelStyle: setTitleStyle(context),
                errorStyle: setErrorTextStyle(context),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.primaryColor,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                isDense: true,
              ),
            ),
            itemAsString: (te.Designation? value) => "${value?.designationName}",
            items: designationList,
            onChanged: (te.Designation? data) async {
              setState(() {
                _selectedDesignation = data!;
              });
            },
          ),
        ),
      );

  //select date
  Widget _getDateField() => Visibility(
          child: Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: applicableDateController,
          readOnly: true,
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2050),
            ).then((value) {
              if (value != null) {
                applicableDateController.text = DateFormat('yyyy-MM-dd').format(value);
                applicableDate = DateFormat('yyyy-MM-dd').parse(value.toString(), true).toString();
              }
            });
          },
          label: "Applicable Date*",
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
      ));
}
