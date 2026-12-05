import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/custom_form_field.dart';
import '../../../../main.dart';
import '../../../../models/company_branch_list_model.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';

class EmpAddBranch extends StatefulWidget {
  final int? empId;
  final int? comid;
  const EmpAddBranch({super.key, this.empId, this.comid});

  @override
  State<EmpAddBranch> createState() => _EmpAddBranchState();
}

class _EmpAddBranchState extends State<EmpAddBranch> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = false;
  // CompanyBranchListModel? _selectBranch;
  // List<CompanyBranchListModel> dataList = [];
  TextEditingController applicableDateController = TextEditingController();

  String? gateDate = DateFormat('yyyy-MM-dd').format(DateTime.now()), gatepassDate;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      await _BranchList();
    });
  }

  _BranchList() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId;
      if (widget.comid != null) {
        companyId = widget.comid;
      } else {
        companyId = prefs.getInt("companyId");
      }
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}$branchDropdownUrl${companyId}";

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            branchs.add(element);
          }
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted) customToast(e.toString());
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
      url = AppColors.baseURL + "empbranch/v1/add";
      Map req = {
        "userMasterID": widget.empId != null ? widget.empId : userid,
        paramBranchMasterID: _selectedBranch?.branchMasterID ?? '',
        "applicableDate": applicableDateController.text,
        "createBy": userid,
        "createByIp": ""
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
          widget.empId != null ? 'Assign Branch' : "Add Branch",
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
                    _branch(),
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

  List<CompanyBranchListModel> branchs = [];
  CompanyBranchListModel? _selectedBranch;

// branch
  Widget _branch() => Padding(
      padding: setTextFormPaddingStyle(context),
      child: DropdownSearch<CompanyBranchListModel>(
        validator: (CompanyBranchListModel? value) {
          if (value == "" || value == null) {
            return 'This field is required';
          } else {
            return null;
          }
        },
        selectedItem: _selectedBranch,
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
            labelText: "Select Branch *",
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
        itemAsString: (CompanyBranchListModel? value) => "${value?.branchName}",
        items: branchs,
        onChanged: (CompanyBranchListModel? data) async {
          setState(() {
            _selectedBranch = data!;
          });
        },
      ));
  int? userId;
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
                gateDate = DateFormat('yyyy-MM-dd').parse(value.toString(), true).toString();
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
