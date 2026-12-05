import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/city_model.dart';
import 'package:hrms/models/state_model.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/constants.dart';
import '../../../../main.dart';
import '../../../../models/country_model.dart';
import '../../../../models/menu/Me%20menu/address/Edit_Address_Model.dart' as te;
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';

class AeAddressScreen extends StatefulWidget {
  final bool isEdit;
  final int? userAddId;
  final int? cityId;
  final int? countryId;
  final int? stateId;
  final int? empId;
  final bool isAdmin;

  const AeAddressScreen({
    super.key,
    this.isEdit = false,
    this.userAddId,
    this.cityId,
    this.countryId,
    this.stateId,
    this.empId,
    this.isAdmin = false,
  });

  @override
  State<AeAddressScreen> createState() => _AeAddressScreenState();
}

class _AeAddressScreenState extends State<AeAddressScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<CountryMaster> countries = [];
  List<StateMaster> states = [];
  List<CityMaster> cities = [];
  bool _loading = false;
  te.Data? dataList;
  CountryMaster? _selectedCountry;
  StateMaster? _selectedState;
  CityMaster? _selectedCity;
  var _selectedAddress;

  TextEditingController houseController = TextEditingController();
  TextEditingController houseNameController = TextEditingController();
  TextEditingController lendMarkController = TextEditingController();
  TextEditingController areaController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      var result = await checkConnectivity();
      if (!result) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          connectionToast(context);
        }
        return;
      }
      if (widget.isEdit) {
        await _loadEdit();
      } else {
        await _loadCountryData();
      }
    });
  }

  _loadEdit() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    String url;
    if (widget.isAdmin) {
      url = "${AppColors.baseURL}useraddress//v1/getbyid/${widget.userAddId}";
    } else {
      url = "${AppColors.baseURL}myDetails/v1/getMyAddressById/${widget.userAddId}";
    }

    await Network().Editaddress(url).then((resp) async {
      if (resp.status == 200) {
        dataList = resp.data;
        houseController.text = dataList?.houseNumber ?? "";
        houseNameController.text = dataList?.houseName ?? "";
        lendMarkController.text = dataList?.landmark ?? "";
        areaController.text = dataList?.area ?? "";
        zipCodeController.text = dataList?.zipcode?.toString() ?? "";
        _selectedAddress = dataList?.addressType;
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }
      await _loadCountryData();
    }).catchError((e) {
      debugPrint(e.toString());
      if (mounted) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      }
    });
  }

  _loadCountryData() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    String url = AppColors.baseURL + getCountryUrl;
    Map req = {"limit": "", "page": ""};

    await Network().getCountries(url, jsonEncode(req)).then((resp) async {
      countries.clear();
      if (resp.isNotEmpty) {
        resp.forEach((element) {
          if (widget.isEdit && widget.countryId != null) {
            if (element.countryMasterId == widget.countryId) {
              if (mounted) {
                setState(() {
                  _selectedCountry = element;
                });
              }
            }
          }
          countries.add(element);
        });
      }
      if (widget.isEdit && _selectedCountry != null) {
        await _loadStateData();
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }
    }).catchError((e) {
      debugPrint(e.toString());
      if (mounted) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      }
    });
  }

  _loadStateData() async {
    String url = AppColors.baseURL + getStateUrl(_selectedCountry?.countryMasterId.toString());

    await Network().getStates(url: url).then((resp) async {
      states.clear();
      if (resp.isNotEmpty) {
        resp.forEach((element) {
          if (widget.isEdit && widget.stateId != null) {
            if (element.stateMasterID == widget.stateId) {
              if (mounted) {
                setState(() {
                  _selectedState = element;
                });
              }
            }
          }
          states.add(element);
        });
      } else {
        _selectedState = StateMaster(stateName: "No State Found");
        _selectedCity = CityMaster(cityName: "No City Found");
      }
      if (widget.isEdit) {
        await _loadCityData();
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }
    }).catchError((e) {
      debugPrint(e.toString());
      if (mounted) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      }
    });
  }

  _loadCityData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + getCityUrl(_selectedState?.stateMasterID.toString());

      await Network().getCities(url: url).then((resp) {
        cities.clear();
        if (resp.isNotEmpty) {
          resp.forEach((element) {
            if (widget.isEdit && element.cityMasterID == widget.cityId) {
              _selectedCity = element;
            }
            cities.add(element);
          });
        }
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(e.toString());
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  _submitApi() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      if (widget.isEdit) {
        String url;
        if (widget.isAdmin) {
          url = "${AppColors.baseURL}useraddress/v1/updatebyid";
        } else {
          url = "${AppColors.baseURL}myDetails/v1/updateMyAddress";
        }

        Map req = {
          "addressType": _selectedAddress,
          "area": areaController.text,
          "cityMasterID": _selectedCity?.cityMasterID ?? "",
          "houseName": houseNameController.text,
          "houseNumber": houseController.text,
          "landmark": lendMarkController.text,
          "userAddressID": widget.userAddId,
          "zipcode": zipCodeController.text,
          "verifyStatus": widget.isAdmin == true ? 1 : 0,
          "updateBy": userId,
        };

        await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
          if (resp.status == 200) {
            customToast(resp.message.toString());
            Navigator.pop(context, true);
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          } else {
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          }
        }).catchError((e) {
          debugPrint(e.toString());
          if (mounted) {
            setState(() {
              _loading = false;
            });
            customToast(e.toString());
          }
        });
      } else {
        String url;
        if (widget.isAdmin) {
          url = "${AppColors.baseURL}/useraddress/v1/add";
        } else {
          url = "${AppColors.baseURL}myDetails/v1/addMyAddress";
        }
        Map req = {
          "addressType": _selectedAddress,
          "area": areaController.text,
          "cityMasterID": _selectedCity!.cityMasterID,
          "houseName": houseNameController.text,
          "houseNumber": houseController.text,
          "landmark": lendMarkController.text,
          "verifyBy": widget.empId != null ? userId : 0,
          "verifyStatus": widget.empId != null ? 1 : 0,
          "zipcode": zipCodeController.text,
          "createBy": userId
        };

        await Network().addaddress(url, jsonEncode(req)).then((resp) {
          if (resp.status == 200) {
            customToast(resp.message.toString());
            Navigator.pop(context, true);
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          } else {
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          }
        }).catchError((e) {
          debugPrint(e.toString());
          if (mounted) {
            setState(() {
              _loading = false;
            });
            customToast(e.toString());
          }
        });
      }
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? "Edit Address" : (widget.empId != null ? "Assign Address" : "Add Address"),
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.done,
            isLoading: _loading,
            onTap: () async {
              FocusScope.of(context).unfocus();
              if (_formKey.currentState!.validate()) {
                await _submitApi();
              } else {
                customToast('Please fill in all the required fields');
              }
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      _getHouseNumber(),
                      _getHouseName(),
                      _getLandmark(),
                      _getArea(),
                      _getCountryDropdown(),
                      _getStateDropdown(),
                      _getCityDropdown(),
                      _getZip(),
                      _getAddresstypedown(),
                      const SizedBox(
                        height: 50,
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _getHouseNumber() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: KFormField(
          controller: houseController,
          label: "House Number *",
          validator: (var args) {
            if (args == null || houseController.text.trim() == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
        ),
      );

  Widget _getHouseName() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: KFormField(
          controller: houseNameController,
          label: "House Name *",
          validator: (var args) {
            if (args == null || houseNameController.text.trim() == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
        ),
      );

  Widget _getLandmark() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: KFormField(
          controller: lendMarkController,
          label: "Landmark *",
          validator: (var args) {
            if (args == null || lendMarkController.text.trim() == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
        ),
      );

  Widget _getArea() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: KFormField(
          controller: areaController,
          label: "Area *",
          validator: (var args) {
            if (args == null || areaController.text.trim() == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
        ),
      );

  Widget _getZip() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: KFormField(
          controller: zipCodeController,
          label: "ZipCode *",
          inputType: TextInputType.number,
          validator: (var args) {
            if (args == null || zipCodeController.text.trim() == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
        ),
      );

  Widget _getCountryDropdown() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: DropdownSearch<CountryMaster>(
          selectedItem: _selectedCountry,
          popupProps: const PopupProps.menu(
            showSearchBox: true,
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Country *",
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
          onChanged: (var data) async {
            if (mounted) {
              setState(() {
                _selectedCountry = data;
                _selectedState = null;
                _selectedCity = null;
              });
            }
            await _loadStateData();
          },
          validator: (var args) {
            if (args == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          itemAsString: (CountryMaster value) => "${value.countryName}",
          items: countries,
        ),
      );

  Widget _getStateDropdown() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: DropdownSearch<StateMaster>(
          selectedItem: _selectedState,
          popupProps: const PopupProps.menu(
            showSearchBox: true,
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "State *",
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
          onChanged: (var data) async {
            if (mounted) {
              setState(() {
                _selectedState = data;
                _selectedCity = null;
              });
            }
            await _loadCityData();
          },
          validator: (var args) {
            if (args == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          itemAsString: (StateMaster value) => "${value.stateName}",
          items: states,
        ),
      );

  Widget _getCityDropdown() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: DropdownSearch<CityMaster>(
          selectedItem: _selectedCity,
          popupProps: const PopupProps.menu(
            showSearchBox: true,
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "City *",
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
          onChanged: (var data) async {
            if (mounted) {
              setState(() {
                _selectedCity = data;
              });
            }
          },
          validator: (var args) {
            if (args == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          itemAsString: (CityMaster value) => "${value.cityName}",
          items: cities,
        ),
      );

  Widget _getAddresstypedown() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: DropdownSearch<String>(
          selectedItem: _selectedAddress,
          popupProps: const PopupProps.menu(
            showSearchBox: false,
            constraints: BoxConstraints(maxHeight: 120),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Address Type *",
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
          onChanged: (var data) async {
            if (mounted) {
              setState(() {
                _selectedAddress = data;
              });
            }
          },
          validator: (var args) {
            if (args == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          items: const [
            "permanent",
            "temporary",
          ],
        ),
      );
}
