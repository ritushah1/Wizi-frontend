import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/main.dart';

class MissPunchFilter extends StatefulWidget {
  final int? cmpID;
  const MissPunchFilter({super.key, this.cmpID});

  @override
  State<MissPunchFilter> createState() => _MissPunchFilterState();
}

class _MissPunchFilterState extends State<MissPunchFilter> {
  var startDate, endDate;
  bool _loading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _BranchList(widget.cmpID);
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          connectionToast(context);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Wrap(
                children: [
                  _branch(),
                  _getDateField(startDateController, "Select Start Date *"),
                  _getDateField(endDateController, "Select End Date *"),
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
                            var result = await checkConnectivity();
                            if (result) {
                              if (_formKey.currentState!.validate()) {
                                Map data = {
                                  'branchId': _selectedBranch?.branchMasterID,
                                  'startdate': DateFormat('yyyy-MM-dd')
                                      .format(startDate),
                                  'enddate':
                                      DateFormat('yyyy-MM-dd').format(endDate),
                                };
                                Navigator.pop(context, data);
                              }
                            } else {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    AppColors.connectError,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            }
                          },
                          title: "    SUBMIT",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Visibility(
                visible: _loading,
                child: loadingProgressbar(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // date filed
  _getDateField(TextEditingController controller, String hint) => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: controller,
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
                if (hint == "Select Start Date *") {
                  startDate = value;
                } else {
                  endDate = value;
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                print("start date : ${startDate}");
                print("end date : ${endDate}");
                if (startDateController.text.trim().isNotEmpty &&
                    endDateController.text.trim().isNotEmpty) {
                  DateTime startDate =
                      DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime endDate =
                      DateFormat('dd-MM-yyyy').parse(endDateController.text);
                  ;
                  if (endDate.isBefore(startDate)) {
                    // Display an error message or handle the invalid selection.
                    customToast("End date cannot be before the start date");
                    print("End date cannot be before the start date");
                    setState(() {
                      controller.text = "";
                    });
                    return;
                  }
                }
              }
            });
          },
          hint: hint,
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

  _BranchList(comId) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url =
          "${AppColors.baseURL}$branchDropdownUrl${comId}";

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
        customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  List<CompanyBranchListModel> branchs = [];
  CompanyBranchListModel? _selectedBranch;

  Widget _branch() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyBranchListModel>(
          selectedItem: _selectedBranch,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            searchFieldProps: TextFieldProps(
              style: setTeamTextStyle(context),
            ),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTeamTextStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Branch",
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              isDense: true,
            ),
          ),
          // validator: (var args) {
          //   if (args == null || _selectedBranch == "") {
          //     return 'This field is required';
          //   } else {
          //     return null;
          //   }
          // },
          onChanged: (CompanyBranchListModel? data) async {
            setState(() {
              _selectedBranch = data;
            });
          },
          itemAsString: (CompanyBranchListModel value) => "${value.branchName}",
          items: branchs.map<CompanyBranchListModel>((var value) {
            return value;
          }).toList(),
        ),
      );
}
