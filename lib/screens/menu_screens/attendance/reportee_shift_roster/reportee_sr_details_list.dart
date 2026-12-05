import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../../../custom_widgets/custom_form_field.dart';
import '../../../../models/menu/attendance/shift_roaster/sr_list_model.dart' as sl;
import '../../../../models/menu/attendance/shift_roaster/sr_list_model.dart';
import '../../../../models/menu/attendance/shift_roaster/sr_submit_model.dart';

class ReporteeShiftRosterDetailsScreen extends StatefulWidget {
  final List<RosterData> rosterData;
  final List<Allshift>? allshift;
  const ReporteeShiftRosterDetailsScreen({super.key, required this.rosterData, this.allshift});

  @override
  State<ReporteeShiftRosterDetailsScreen> createState() => _ReporteeShiftRosterDetailsScreenState();
}

class _ReporteeShiftRosterDetailsScreenState extends State<ReporteeShiftRosterDetailsScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = false;

  Future<void> _addWeekOff(String applicableDate, dynamic nowApplicableDate, String remarks, int index) async {
    _loading = true;
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}weekoffShuffle/v1/add';

      Map req = {
        "userMasterID": [widget.rosterData.first.userMasterID],
        "weekoffShuffled": nowApplicableDate,
        "shuffled": applicableDate,
        "remarks": remarks
      };

      await Network.postRequest<ShiftRoasterSubmitModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ShiftRoasterSubmitModel.fromJson(json),
      ).then(
        (resp) {
          if (resp.status == 200) {
            _loading = false;
            int respCount = resp.addedCount ?? 0;
            if (respCount > 0) {
              widget.rosterData[index].isWeekOff = !widget.rosterData[index].isWeekOff;
            }
            customToast(resp.message.toString());
            Navigator.pop(context, widget.rosterData);
            setState(() {});
          } else if (resp.status == sessionTimeout) {
            SessionExpireAlert().show(context);
          } else {
            customToast(resp.message.toString());
          }
          _loading = false;
        },
      ).catchError((e) {
        _loading = false;

        if (mounted) customToast(e.toString());
      });
    } else {
      _loading = false;

      connectionToast(context);
    }
  }

  Future<void> _changeWeekOff(dynamic nowApplicableDate, int index) async {
    _loading = true;

    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}weekoffShuffle/v1/changeWeekOff';
      widget.rosterData[index].isWeekOff = !widget.rosterData[index].isWeekOff;
      Map req = {
        "userMasterID": widget.rosterData.first.userMasterID,
        "date": nowApplicableDate,
        "isWeekOff": widget.rosterData[index].isWeekOff
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then(
        (resp) {
          if (resp.status == 200) {
            _loading = false;

            customToast(resp.message.toString());
            Navigator.pop(context, widget.rosterData);
            setState(() {});
          } else if (resp.status == sessionTimeout) {
            SessionExpireAlert().show(context);
          } else {
            customToast(resp.message.toString());
          }
          _loading = false;
        },
      ).catchError((e) {
        _loading = false;

        if (mounted) customToast(e.toString());
      });
    } else {
      _loading = false;

      connectionToast(context);
    }
  }

  @override
  void initState() {
    for (var element in widget.rosterData) {
      if (widget.allshift != null) {
        for (var shift in widget.allshift!) {
          if (element.shiftID.toString() == shift.shiftID.toString()) {
            element.selectedShift = shift;
          }
        }
      }
    }
    setState(() {});
    super.initState();
  }

  Widget setActionIconStyle(BuildContext context, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: InkWell(
        onTap: onTap,
        child: Container(
            decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.white,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(5)),
            child: const Center(
                child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text("Validate"),
            ))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, widget.rosterData);
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Reportee Shift Roster",
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
          actions: [
            setActionIconStyle(context, onTap: () async {
              var result = await checkConnectivity();
              if (result) {
                FocusScope.of(context).unfocus();
                if (_formKey.currentState!.validate()) {
                  customToast("Records verified!");
                  Navigator.pop(context, widget.rosterData);
                } else {
                  customToast("Some records still pending verification");
                }
              } else {
                connectionToast(context);
              }
            })
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.always,
            child: SingleChildScrollView(
              child: Column(
                  children: widget.rosterData.map((e) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Material(
                    elevation: 3,
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    child: Column(
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(convertYYYYToDD(e.shiftRosterDate)),
                            ),
                            const Divider(
                              thickness: 1.5,
                            ),
                            _shift(widget.rosterData.indexOf(e)),
                            CheckboxListTile(
                              value: e.isWeekOff,
                              onChanged: (value) {
                                weekOffAction(widget.rosterData.indexOf(e));
                              },
                              title: const Text("Week Off"),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList()),
            ),
          ),
        ),
      ),
    );
  }

  void weekOffAction(int index) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    String selectedOption = 'Yes';
    String? selectedApplicableDate;
    final applicableDateController = TextEditingController();
    final remarkControl = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Week Off",
                  style: setAppBarStyle(context).copyWith(color: Colors.black),
                ),
                setCloseIconStyle(context),
              ],
            ),
            content: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FormField<String>(
                      initialValue: selectedOption,
                      builder: (state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Presents Require For Attendance Bonus *",
                              style: setTitleStyle(context),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: <Widget>[
                                Radio<String>(
                                  value: "Yes",
                                  groupValue: selectedOption,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedOption = value.toString();
                                    });
                                  },
                                ),
                                Flexible(
                                  child: Text(
                                    "Yes, I would like to Shuffle Week-Off.",
                                    style: setGreySubTitleStyle(context),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Radio<String>(
                                  value: "No",
                                  groupValue: selectedOption,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedOption = value.toString();
                                    });
                                  },
                                ),
                                Flexible(
                                  child: Text(
                                    "No, I would like to Give/Remove Week-Off.",
                                    style: setGreySubTitleStyle(context),
                                  ),
                                ),
                              ],
                            ),
                            if (state.hasError)
                              Text(
                                state.errorText ?? '',
                                style: const TextStyle(color: Colors.red),
                              ),
                          ],
                        );
                      },
                      validator: (value) {
                        if (selectedOption.isEmpty) {
                          return "This field is required";
                        }
                        return null;
                      },
                    ),
                    Visibility(
                      visible: selectedOption == 'Yes',
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 8,
                          ),
                          KFormField(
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
                                  applicableDateController.text = DateFormat('dd-MM-yyy').format(value);
                                  selectedApplicableDate =
                                      DateFormat('yyyy-MM-dd').parse(value.toString(), true).toString();
                                }
                              });
                            },
                            label: "Week Off Shuffle Date *",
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
                          const SizedBox(
                            height: 8,
                          ),
                          Padding(
                            padding: setTextFormPaddingStyle(context),
                            child: KFormField(
                              controller: TextEditingController(
                                  text: convertYYYYToDD(widget.rosterData[index].shiftRosterDate)),
                              readOnly: true,
                              enable: false,
                              label: "New Week Off Shuffled Date *",
                              suffix: Icon(
                                Icons.date_range,
                                size: MediaQuery.of(context).size.height * 0.025,
                              ),
                            ),
                          ),
                          Padding(
                            padding: setTextFormPaddingStyle(context),
                            child: KFormField(
                              controller: remarkControl,
                              label: 'Remark *',
                              minLines: 2,
                              maxLines: 3,
                              validator: (String? arg) {
                                if (arg!.isEmpty) {
                                  return 'Please enter remarks';
                                } else {
                                  return null;
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        KElevatedBtn(
                          onPressed: _loading
                              ? null
                              : () async {
                                  FocusScope.of(context).unfocus();
                                  if (formKey.currentState!.validate()) {
                                    if (selectedOption == 'Yes') {
                                      await _addWeekOff(selectedApplicableDate!,
                                          widget.rosterData[index].shiftRosterDate, remarkControl.text, index);
                                    } else {
                                      await _changeWeekOff(widget.rosterData[index].shiftRosterDate, index);
                                    }
                                  }
                                },
                          btnText: 'Submit',
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _shift(int index) => Padding(
        padding: const EdgeInsets.all(10),
        child: DropdownSearch<sl.Allshift>(
          validator: widget.rosterData[index].isWeekOff
              ? null
              : (sl.Allshift? value) {
                  if (value == null) {
                    return 'This field is required';
                  } else {
                    return null;
                  }
                },
          selectedItem: widget.rosterData[index].selectedShift,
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
              labelText: widget.rosterData[index].isWeekOff ? "Select Shift" : "Select Shift *",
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
          itemAsString: (sl.Allshift? value) => "${value?.shiftName}",
          items: widget.allshift ?? [],
          onChanged: (sl.Allshift? data) async {
            setState(() {
              widget.rosterData[index].selectedShift = data;
              widget.rosterData[index].shiftID = data!.shiftID!;
            });
          },
        ),
      );
}
