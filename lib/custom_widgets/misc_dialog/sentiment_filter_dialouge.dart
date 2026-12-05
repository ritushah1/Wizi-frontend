import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../misc/custom_button.dart';
import '../custom_form_field.dart';

class SentimentFilterDialouge extends StatefulWidget {
  const SentimentFilterDialouge({Key? key}) : super(key: key);

  @override
  _SentimentFilterDialougeState createState() => _SentimentFilterDialougeState();
}

class _SentimentFilterDialougeState extends State<SentimentFilterDialouge> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  var startDate, endDate;
  List<dynamic> StatusName = [
    "Happy",
    "Not Sure",
    "Stressed",
    "Sad",
    "Angry",
    "OK",
  ];
  var _selectedMood;
  var _selectedMoodValue;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          _mood(),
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
                    var result = await checkConnectivity();
                    if (result) {
                      FocusScope.of(context).unfocus();
                      if (_formKey.currentState!.validate()) {
                        Map data = {
                          paramStartDate:
                              DateFormat('yyyy-MM-dd').format(DateTime.parse(startDate)),
                          paramEndDate: DateFormat('yyyy-MM-dd').format(DateTime.parse(endDate)),
                          paramMood: _selectedMoodValue,
                        };
                        Navigator.pop(context, data);
                      }
                    } else {
                      Navigator.pop(context);
                      customToast(AppColors.connectError);
                    }
                  },
                  title: "    SUBMIT",
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  _getDateField(TextEditingController controller, String hint) => Padding(
        padding: const EdgeInsets.all(5),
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
                  startDate = DateFormat('yyyy-MM-dd').format(value).toString();
                } else {
                  endDate = DateFormat('yyyy-MM-dd').format(value).toString();
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                print("start date : ${startDate}");
                print("end date : ${endDate}");
                if (startDateController.text.trim().isNotEmpty &&
                    endDateController.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);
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

  Widget _mood() => Visibility(
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: DropdownButtonFormField(
            style: setTeamTextStyle(context),
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
            decoration: InputDecoration(
              labelText: "Select Mood",
              labelStyle: setTitleStyle(context),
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
            isExpanded: true,
            value: _selectedMood,
            // validator: (var args) {
            //   if (args == null || _selectedStatus == "") {
            //     return 'This field is required';
            //   } else {
            //     return null;
            //   }
            // },
            items: StatusName.map((dynamic val) {
              return DropdownMenuItem<String>(
                value: val,
                child: Text(val),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedMood = newValue;
                if (_selectedMood == 'Happy') {
                  _selectedMoodValue = "happy";
                } else if (_selectedMood == 'Not Sure') {
                  _selectedMoodValue = "notSure";
                } else if (_selectedMood == 'Stressed') {
                  _selectedMoodValue = "stressed";
                } else if (_selectedMood == 'Sad') {
                  _selectedMoodValue = "sad";
                } else if (_selectedMood == 'Angry') {
                  _selectedMoodValue = "angry";
                } else if (_selectedMood == 'OK') {
                  _selectedMoodValue = "ok";
                }
              });
            },
          ),
        ),
      );

// List apiText = ["happy", "notSure", "stressed", "sad", "angry", "ok"];
// List keysList = ["Happy", "Not Sure", "Stressed", "Sad", "Angry", "OK"];
}
