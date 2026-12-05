import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class SelectedEmploymentType {
  final List<String> selectedData;
  SelectedEmploymentType(this.selectedData);
}

class EmploymentTypeSelectionScreen extends StatefulWidget {
  const EmploymentTypeSelectionScreen({super.key});

  @override
  State<EmploymentTypeSelectionScreen> createState() =>
      _EmploymentTypeSelectionScreenState();
}

class _EmploymentTypeSelectionScreenState
    extends State<EmploymentTypeSelectionScreen> {

  List<EmploymentType> dataList = [];
  List<EmploymentType> duplicateList = [];

  Set<EmploymentType> selectedItems = {};

  @override
  void initState() {
    super.initState();

    dataList = List.from(employmentTypeList);
    duplicateList = List.from(employmentTypeList);
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Employment Type"),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: selectedItems.isNotEmpty,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  SelectedEmploymentType(
                    selectedItems.map((e) => e.value).toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [

          /// SEARCH
          Container(
            color: Colors.grey,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: TextField(
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              onChanged: filterSearchResults,
              style: setTitleStyle(context),
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                hintText: "Search Here",
                hintStyle: setTitleStyle(context),
                contentPadding: const EdgeInsets.only(left: 10),
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
              ),
            ),
          ),

          /// SELECT ALL
          if (dataList.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 15, top: 5),
              child: Row(
                children: [
                  Checkbox(
                    value: dataList.every((e) => selectedItems.contains(e)),
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          selectedItems.addAll(dataList);
                        } else {
                          selectedItems.removeAll(dataList);
                        }
                      });
                    },
                  ),
                  const Text("Select All"),
                ],
              ),
            ),

          const Divider(thickness: 1.5),

          /// LIST
          Expanded(
            child: dataList.isEmpty
                ? const Center(child: Text("Data not found!!"))
                : ListView.separated(
              itemCount: dataList.length,
              separatorBuilder: (_, __) =>
              const Divider(color: Colors.grey, height: 1),
              itemBuilder: (context, index) {

                final item = dataList[index];
                final isSelected = selectedItems.contains(item);

                return ListTile(
                  leading: Checkbox(
                    value: isSelected,
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          selectedItems.add(item);
                        } else {
                          selectedItems.remove(item);
                        }
                      });
                    },
                  ),
                  title: Text(item.key),
                  onTap: () {
                    setState(() {
                      if (selectedItems.contains(item)) {
                        selectedItems.remove(item);
                      } else {
                        selectedItems.add(item);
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

  void filterSearchResults(String query) {
    if (query.isEmpty) {
      setState(() {
        dataList = List.from(duplicateList);
      });
      return;
    }

    setState(() {
      dataList = duplicateList
          .where((item) =>
          item.key.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }
}