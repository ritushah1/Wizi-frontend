import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import '../custom_widgets/custom_elevated_btn.dart';
import '../responsive_ui/responsive_ui.dart';
import 'app_colors.dart';

dialogPrimaryYesBtn({VoidCallback? onPressed}) {
  return KElevatedBtn(
    onPressed: onPressed,
    btnText: 'Yes',
  );
}

dialogPrimaryNoBtn({VoidCallback? onPressed}) {
  return KElevatedBtn(
    onPressed: () {
      onPressed!();
      // Navigator.pop(context);
    },
    btnText: 'No',
  );
}

loadingProgressbar() {
  return const Stack(
    alignment: Alignment.center,
    children: [
      Center(
        child: CircularProgressIndicator(),
      ),
    ],
  );
}

BoxDecoration primaryDecoration() => BoxDecoration(
      gradient: const LinearGradient(
        stops: [
          0.012,
          0.012,
        ],
        colors: [
          AppColors.primaryColor,
          Colors.white,
        ],
      ),
      boxShadow: const [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 8.0,
          offset: Offset(
            0.0,
            5.0,
          ),
        ),
      ],
      borderRadius: BorderRadius.circular(
        10,
      ),
    );

class CommonLeftBorderCard extends StatelessWidget {
  final Widget child;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const CommonLeftBorderCard({
    super.key,
    required this.child,
    this.borderColor = AppColors.primaryColor,
    this.borderWidth = 3.5,
    this.borderRadius = 10.0,
    this.margin,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6.0,
            offset: Offset(0.0, 2.0),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: borderColor,
                width: borderWidth,
              ),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

Widget appBarActionIcon({required IconData icon, VoidCallback? onTap, bool isLeading = false, required double size}) {
  return Padding(
    padding: isLeading ? const EdgeInsets.only(left: 15.0) : const EdgeInsets.only(right: 15.0),
    child: InkWell(
      onTap: onTap,
      child: CircleAvatar(
          backgroundColor: Colors.white, radius: 30, child: Icon(icon, color: AppColors.iconColor, size: size)),
    ),
  );
}



Widget countWidget(int index, dynamic totalCount, context) {
  return Padding(
    padding: const EdgeInsets.all(4.0),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8.0,
      ),
      child: Row(
        children: [
          const Spacer(
            flex: 7,
          ),
          const Expanded(
            child: Divider(
              thickness: 1,
            ),
          ),
          totalCount == 0
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "  /  ",
                    style: setGreySub2TitleStyle(context),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "${index + 1} / ${totalCount}",
                    style: setGreySub2TitleStyle(context),
                  ),
                ),
          const Expanded(
            child: Divider(
              thickness: 1,
            ),
          )
        ],
      ),
    ),
  );
}

Widget paddingWidget(int index, dynamic totalCount) {
  if (totalCount == 0) {
    return const SizedBox.shrink();
  }
  return Visibility(
      visible: index + 1 == totalCount,
      child: const SizedBox(
        height: 8,
      ));
}

class StatusBadge extends StatelessWidget {
  final String status;
  final TextStyle Function(BuildContext, Color) textStyleBuilder;

  const StatusBadge({
    required this.status,
    required this.textStyleBuilder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = {
          "Rejected": const Color(0xFFFFC3BF),
          "Approved": const Color(0xFFDBF9E8),
          "Accepted": const Color(0xFFDBF9E8),
          "Paid": const Color(0xFFDFFCF7),
          "Pending": const Color(0xFFFFE5B7),
        }[status] ??
        const Color(0xFFFFE5B7);

    final borderColor = {
          "Rejected": const Color(0xFFF64D43),
          "Approved": const Color(0xFF4FA365),
          "Accepted": const Color(0xFF4FA365),
          "Paid": const Color(0xFF47ADC5),
          "Pending": const Color(0xFFFCB63B),
        }[status] ??
        const Color(0xFFFCB63B);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: bgColor,
        border: Border.all(color: borderColor),
      ),
      child: Text(
        status.toUpperCase(),
        style: textStyleBuilder(context, borderColor),
      ),
    );
  }
}

Widget fileType(String? selectFileType, context) {
  return Padding(
    padding: const EdgeInsets.only(left: 10, right: 10, top: 15),
    child: DropdownButtonFormField(
      validator: (value) {
        if (value == "" || value == null) {
          return "This field is required";
        } else {
          return null;
        }
      },
      isDense: true,
      isExpanded: true,
      value: selectFileType,
      decoration: InputDecoration(
        labelText: "Select File Type *",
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
      items: <String>[
        'csv',
        'xlsx',
      ].map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (String? value) {
        selectFileType = value;
      },
    ),
  );
}
//wo validator
// KDropdown<CompanyData>(
// selectedItem: _selectedCompany,
// items: companyList,
// label: "Select Company",
// itemAsString: (e) => e.companyName ?? '',
// onChanged: (val) {
// _selectedCompany = val;
// },
// )
//with valdiator
// KDropdown<CompanyData>(
// selectedItem: _selectedCompany,
// items: companyList,
// label: "Select Company *",
// enableSearch: true,
// validator: (val) =>
// val == null ? 'This field is required' : null,
// itemAsString: (e) => e.companyName ?? '',
// onChanged: (val) {
// _selectedCompany = val;
// },
// )

class KDropdown<T> extends StatelessWidget {
  final T? selectedItem;
  final List<T> items;
  final String label;
  final void Function(T?) onChanged;
  final String Function(T) itemAsString;

  final bool enableSearch;
  final String? Function(T?)? validator;

  /// Optional overrides (rarely needed)
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final double? maxDropDownHeight;
  final bool enabled;
  final AutovalidateMode? autoValidateMode;

  const KDropdown({
    super.key,
    required this.selectedItem,
    required this.items,
    required this.label,
    required this.onChanged,
    required this.itemAsString,
    this.enableSearch = false,
    this.validator,
    this.textStyle,
    this.labelStyle,
    this.enabled = true,
    this.maxDropDownHeight,
    this.autoValidateMode,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTextStyle = textStyle ?? setTeamTextStyle(context);

    final effectiveLabelStyle = labelStyle ?? setTitleStyle(context);

    return DropdownSearch<T>(
      autoValidateMode: autoValidateMode ?? AutovalidateMode.onUserInteraction,
      enabled: enabled,
      selectedItem: selectedItem,
      items: items,
      onChanged: onChanged,
      // optional validator
      validator: validator,
      popupProps: PopupProps.menu(
        constraints: maxDropDownHeight == null
            ? BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3)
            : BoxConstraints(maxHeight: maxDropDownHeight!),
        showSearchBox: enableSearch,
        searchFieldProps: TextFieldProps(
          style: effectiveTextStyle,
        ),
      ),

      dropdownButtonProps: DropdownButtonProps(
        icon: const Icon(Icons.arrow_drop_down),
        iconSize: MediaQuery.of(context).size.width / 15,
      ),

      dropdownDecoratorProps: DropDownDecoratorProps(
        baseStyle: effectiveTextStyle,
        dropdownSearchDecoration: InputDecoration(
          labelText: label,
          labelStyle: effectiveLabelStyle,
          filled: true,
          fillColor: Colors.white,
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Colors.grey,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 1.5,
            ),
          ),
        ),
      ),

      itemAsString: itemAsString,
    );
  }
}
