import 'package:flutter/material.dart';
import 'package:hrms/models/menu/master/food_allowance_policy/active_shift_model.dart' as shift;

class FoodAllowanceInTimeItem {
  int? id;
  shift.Data selectedShift;
  TextEditingController timeController;
  TextEditingController amountController;
  String allowanceType;
  bool isDeleted;

  FoodAllowanceInTimeItem({
    this.id,
    shift.Data? selectedShift,
    String? time,
    String? amount,
    this.allowanceType = "in",
    this.isDeleted = false,
  })  : selectedShift = selectedShift ?? shift.Data(shiftName: ""),
        timeController = TextEditingController(text: time ?? ""),
        amountController = TextEditingController(text: amount ?? "");

  void dispose() {
    timeController.dispose();
    amountController.dispose();
  }
}

class FoodAllowanceOutTimeItem {
  int? id;
  shift.Data selectedShift;
  TextEditingController timeController;
  TextEditingController timeController2;
  TextEditingController amountController;
  TextEditingController amountController2;
  String allowanceType;
  bool isDeleted;
  bool showSecondTime;

  FoodAllowanceOutTimeItem({
    this.id,
    shift.Data? selectedShift,
    String? time,
    String? time2,
    String? amount,
    String? amount2,
    this.allowanceType = "out",
    this.isDeleted = false,
    this.showSecondTime = false,
  })  : selectedShift = selectedShift ?? shift.Data(shiftName: ""),
        timeController = TextEditingController(text: time ?? ""),
        timeController2 = TextEditingController(text: time2 ?? ""),
        amountController = TextEditingController(text: amount ?? ""),
        amountController2 = TextEditingController(text: amount2 ?? "");

  void dispose() {
    timeController.dispose();
    timeController2.dispose();
    amountController.dispose();
    amountController2.dispose();
  }
}

class AllowanceOnInTime {
  String? id;
  shift.Data? selectedShift;
  TextEditingController inTimeAmount;
  bool isDelete;

  AllowanceOnInTime({
    this.id,
    this.selectedShift,
    String? amount,
    this.isDelete = false,
  }) : inTimeAmount = TextEditingController(text: amount ?? "");

  void dispose() {
    inTimeAmount.dispose();
  }
}