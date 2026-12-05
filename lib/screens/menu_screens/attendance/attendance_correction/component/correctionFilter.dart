import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/req_constants.dart';
import '../../../../../custom_widgets/misc/custom_button.dart';
import '../../../../../main.dart';
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'package:hrms/models/menu/master/ad_reason_models/ad_reason_list_model.dart' as te;

class CorrectionRequestFilter extends StatefulWidget {
  const CorrectionRequestFilter({Key? key}) : super(key: key);

  @override
  _CorrectionRequestFilterState createState() => _CorrectionRequestFilterState();
}

class _CorrectionRequestFilterState extends State<CorrectionRequestFilter> {
  var startDate;
  var endDate;
  List<te.Data> reasonList = [];

  @override
  void initState() {
    super.initState();
    _loadReasonsList();
  }

  bool _loading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();

  _loadReasonsList() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? comid = prefs.getInt('companyId');
      String url = AppColors.baseURL + "attendanceCorrectionReason/v1/list";
      Map req = {
        "companyMasterID": comid,
      };
      await Network.postRequest<te.AdReasonListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => te.AdReasonListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          reasonList.clear();
          resp.data?.forEach((element) {
            reasonList.add(element);
          });
          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Wrap(
              children: [
                _getDateField(startDateCtrl, "Select From Date"),
                _getDateField(endDateCtrl, "Select To Date"),
                _reasonList(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.01,
                        bottom: MediaQuery.of(context).size.height * 0.01,
                      ),
                      child: CustomButton(
                        title: "    SUBMIT",
                        onPressed: () async {
                          var result = await checkConnectivity();
                          if (result) {
                            if (_formKey.currentState!.validate()) {
                              Map data = {
                                paramStartDate: startDate,
                                paramEndDate: endDate,
                                'reason': _selectedReason?.attendanceCorrectionReasonID,
                              };
                              Navigator.pop(context, data);
                            } else {
                              return null;
                            }
                          } else {
                            connectionToast(context);
                            Navigator.pop(context);
                          }
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
            if (_loading)
              Center(
                child: CircularProgressIndicator(),
              )
          ],
        ),
      ),
    );
  }

  te.Data? _selectedReason;
  Widget _reasonList() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
          child: DropdownSearch<te.Data>(
            // validator: (te.Data? value) {
            //   if (value == "" || value == null) {
            //     return 'This field is required';
            //   } else {
            //     return null;
            //   }
            // },
            selectedItem: _selectedReason,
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
                labelText: "Select Reason",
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
            itemAsString: (te.Data? value) => "${value?.reason}",
            items: reasonList,
            onChanged: (te.Data? data) async {
              setState(() {
                _selectedReason = data;
              });
            },
          ),
        ),
      );

// date filter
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
                if (hint == "Select From Date") {
                  startDate = DateFormat('yyyy-MM-dd').format(value).toString();
                } else {
                  endDate = DateFormat('yyyy-MM-dd').format(value).toString();
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                if (startDateCtrl.text.trim().isNotEmpty && endDateCtrl.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateCtrl.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateCtrl.text);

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
          label: hint,
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if ((startDateCtrl.text.trim().isNotEmpty && endDateCtrl.text.trim().isEmpty) ||
                (startDateCtrl.text.trim().isEmpty && endDateCtrl.text.trim().isNotEmpty)) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );
}
