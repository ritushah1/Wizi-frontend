import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';

class SimpleDateFilter extends StatefulWidget {
  const SimpleDateFilter({Key? key}) : super(key: key);

  @override
  _SimpleDateFilterState createState() => _SimpleDateFilterState();
}

class _SimpleDateFilterState extends State<SimpleDateFilter> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  var startDate;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          _getDateField(startDateController, "Select Date *"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.01,
                  bottom: MediaQuery.of(context).size.height * 0.01,
                ),
                child: CustomButton(
                  onPressed: () {
                    FocusScope.of(context).unfocus();

                    if (_formKey.currentState!.validate()) {
                      Map data = {
                        paramStartDate: startDate,
                      };
                      Navigator.pop(context, data);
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
                startDate = DateFormat('yyyy-MM-dd').format(value).toString();
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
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
}
