import 'package:flutter/material.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class AttendanceShowFieldsData {
  final List<String> selectedFields;
  AttendanceShowFieldsData(this.selectedFields);
}

class AttendanceFieldsData {
  bool isSelected;
  String field;
  AttendanceFieldsData({required this.field, this.isSelected = false});
}

class AttendanceShowFieldsScreen extends StatefulWidget {
  final List<String> initialSelected;
  const AttendanceShowFieldsScreen({super.key, required this.initialSelected});

  @override
  State<AttendanceShowFieldsScreen> createState() => _AttendanceShowFieldsScreenState();
}

class _AttendanceShowFieldsScreenState extends State<AttendanceShowFieldsScreen> {
  static const List<String> _allFields = [
    "P",
    "A",
    "W",
    "H",
    "HFD",
    "Present On Holiday",
    "Present On Weekoff",
    "Approved Leave",
    "Pending Leave",
    "Approved OD",
    "Pending OD",
  ];

  late List<AttendanceFieldsData> statusList;
  late List<AttendanceFieldsData> duplicateList;
  late List<String> selectedIds;

  @override
  void initState() {
    super.initState();
    selectedIds = List<String>.from(widget.initialSelected);
    statusList = _allFields
        .map((f) => AttendanceFieldsData(
              field: f,
              isSelected: selectedIds.contains(f),
            ))
        .toList();
    duplicateList = _allFields
        .map((f) => AttendanceFieldsData(
              field: f,
              isSelected: selectedIds.contains(f),
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text("Show Fields", style: setAppBarStyle(context)),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.check,
            onTap: () {
              Navigator.pop(context, AttendanceShowFieldsData(selectedIds));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.grey,
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
            child: TextField(
              onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
              onChanged: _filterSearchResults,
              style: setTitleStyle(context),
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                hintText: "Search Here",
                hintStyle: setTitleStyle(context),
                contentPadding: const EdgeInsets.only(left: 10.0),
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15.0)),
                ),
              ),
            ),
          ),
          // Select All row
          Padding(
            padding: const EdgeInsets.only(left: 15, top: 5),
            child: Row(
              children: [
                Checkbox(
                  value: selectedIds.length == _allFields.length,
                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        selectedIds = List<String>.from(_allFields);
                        for (final item in statusList) {
                          item.isSelected = true;
                        }
                        for (final item in duplicateList) {
                          item.isSelected = true;
                        }
                      } else {
                        selectedIds.clear();
                        for (final item in statusList) {
                          item.isSelected = false;
                        }
                        for (final item in duplicateList) {
                          item.isSelected = false;
                        }
                      }
                    });
                  },
                ),
                Text("Select All", style: setTitleStyle(context)),
              ],
            ),
          ),
          const Divider(thickness: 1.5),
          // List
          Expanded(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: statusList.length,
              padding: const EdgeInsets.only(bottom: 15.0),
              separatorBuilder: (_, __) => const Divider(color: Colors.grey, height: 1.0),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                  child: Row(
                    children: [
                      Checkbox(
                        value: statusList[index].isSelected,
                        onChanged: (value) {
                          setState(() {
                            statusList[index].isSelected = value ?? false;
                            // keep duplicateList in sync
                            final dupIdx = duplicateList.indexWhere((d) => d.field == statusList[index].field);
                            if (dupIdx != -1) {
                              duplicateList[dupIdx].isSelected = value ?? false;
                            }
                            if (value == true) {
                              if (!selectedIds.contains(statusList[index].field)) {
                                selectedIds.add(statusList[index].field);
                              }
                            } else {
                              selectedIds.remove(statusList[index].field);
                            }
                          });
                        },
                      ),
                      Expanded(
                        child: ListTile(
                          title: Text(
                            statusList[index].field,
                            style: setTitleStyle(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _filterSearchResults(String query) {
    if (query.isNotEmpty) {
      final filtered = duplicateList
          .where((item) => item.field.toLowerCase().contains(query.toLowerCase()))
          .map((item) => AttendanceFieldsData(
                field: item.field,
                isSelected: item.isSelected,
              ))
          .toList();
      setState(() {
        statusList
          ..clear()
          ..addAll(filtered);
      });
    } else {
      setState(() {
        statusList
          ..clear()
          ..addAll(duplicateList.map((item) => AttendanceFieldsData(
                field: item.field,
                isSelected: item.isSelected,
              )));
      });
    }
  }
}
