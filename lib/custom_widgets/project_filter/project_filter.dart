import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/master/employee_master/emp_project/emp_project_list_model.dart' as proj;

class MultipleProjectData {
  final List<String?> selectedIds;
  final List<String> selectedProjects;

  MultipleProjectData(this.selectedIds, this.selectedProjects);
}

class MultipleProjectFilter extends StatefulWidget {
  final String? cmpId;
  final List<proj.Data> projectList;

  const MultipleProjectFilter({
    super.key,
    this.cmpId,
    required this.projectList,
  });

  @override
  State<MultipleProjectFilter> createState() => _MultipleProjectFilterState();
}

class _MultipleProjectFilterState extends State<MultipleProjectFilter> {
  List<proj.Data> dataList = [];
  List<proj.Data> duplicateList = [];
  List<String?> selectedIds = [];
  List<String> selectedData = [];

  @override
  void initState() {
    super.initState();
    dataList = List.from(widget.projectList);
    duplicateList = List.from(widget.projectList);
  }

  void _filterSearchResults(String query) {
    if (query.isEmpty) {
      setState(() {
        dataList = List.from(duplicateList);
      });
    } else {
      setState(() {
        dataList = duplicateList
            .where((item) => item.projectName?.toLowerCase().contains(query.toLowerCase()) ?? false)
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Project",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: selectedIds.isNotEmpty,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(context, MultipleProjectData(selectedIds, selectedData));
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              onChanged: _filterSearchResults,
              decoration: InputDecoration(
                labelText: "Search",
                hintText: "Search",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: dataList.isEmpty
                ? const EmptyWidget(msg: "No projects found")
                : ListView.builder(
                    itemCount: dataList.length,
                    itemBuilder: (context, index) {
                      final project = dataList[index];
                      final isSelected = selectedIds.contains(project.projectID);

                      return CheckboxListTile(
                        title: Text(
                          project.projectName ?? "",
                          style: setTitleStyle(context),
                        ),
                        value: isSelected,
                        onChanged: (bool? value) {
                          setState(() {
                            if (value == true) {
                              selectedIds.add(project.projectID);
                              selectedData.add(project.projectName ?? "");
                            } else {
                              selectedIds.remove(project.projectID);
                              selectedData.remove(project.projectName ?? "");
                            }
                          });
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
