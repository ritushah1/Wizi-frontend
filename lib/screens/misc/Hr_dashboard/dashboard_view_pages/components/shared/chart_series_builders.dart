import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

/// Chart data model for sample data (matches original definition)
class ChartSampleData {
  ChartSampleData({
    this.y,
    this.x,
    this.Present,
    this.Halfday,
    this.MissPunch,
    this.Holiday,
    this.weekoff,
    this.Leave,
    this.Absent,
    this.pointColor,
    this.size,
    this.text,
    this.open,
    this.close,
    this.low,
    this.high,
    this.volume,
  });

  final dynamic x;
  final num? Present, y, close, Halfday, MissPunch, Holiday, weekoff, Leave, Absent, size, open, low, high, volume;
  final Color? pointColor;
  final String? text;
}

/// Chart data model for attendance charts (matches original definition)
class ChartAttendanceData {
  ChartAttendanceData(
      {this.x,
      this.y,
      this.xValue,
      this.yValue,
      this.secondSeriesYValue,
      this.thirdSeriesYValue,
      this.pointColor,
      this.size,
      this.text,
      this.open,
      this.close,
      this.low,
      this.high,
      this.volume});

  final dynamic x;
  final num? y;
  final dynamic xValue;
  final num? yValue, close, secondSeriesYValue, thirdSeriesYValue, size, open, low, high, volume;
  final Color? pointColor;
  final String? text;
}

/// Builds chart series for employee status doughnut chart
List<DoughnutSeries<ChartAttendanceData, String>> buildDefaultDoughnutSeries(
  int index,
  List<dynamic> dataList,
) {
  return <DoughnutSeries<ChartAttendanceData, String>>[
    DoughnutSeries<ChartAttendanceData, String>(
      radius: '80%',
      explode: true,
      dataSource: <ChartAttendanceData>[
        ChartAttendanceData(
          x: 'Active : ${dataList[index].totalActive}',
          y: dataList[index].totalActive,
        ),
        ChartAttendanceData(
          x: 'Deactive : ${dataList[index].totalDeactive}',
          y: dataList[index].totalDeactive,
        ),
        ChartAttendanceData(
          x: 'Left : ${dataList[index].totalLeftEmployee}',
          y: dataList[index].totalLeftEmployee,
        ),
      ],
      enableTooltip: true,
      xValueMapper: (ChartAttendanceData data, _) => data.x as String,
      yValueMapper: (ChartAttendanceData data, _) => data.y,
      dataLabelMapper: (ChartAttendanceData data, _) => data.text,
      dataLabelSettings: const DataLabelSettings(isVisible: true),
    )
  ];
}

/// Builds chart series for punch in/out pie chart
List<PieSeries<ChartAttendanceData, String>> buildPunchInOutPieSeries(
  dynamic punchPieData,
) {
  return <PieSeries<ChartAttendanceData, String>>[
    PieSeries<ChartAttendanceData, String>(
      radius: '80%',
      explode: true,
      dataSource: <ChartAttendanceData>[
        ChartAttendanceData(
          x: 'Punch In : ${punchPieData?.totalPunchin}',
          y: punchPieData?.totalPunchin,
        ),
        ChartAttendanceData(
          x: 'Punch Out : ${punchPieData?.totalPunchout}',
          y: punchPieData?.totalPunchout,
        ),
        ChartAttendanceData(
          x: 'Not Punch In : ${punchPieData?.totalNotpunchin}',
          y: punchPieData?.totalNotpunchin,
        ),
        ChartAttendanceData(
          x: 'On Leave : ${punchPieData?.totalOnLeave}',
          y: punchPieData?.totalOnLeave,
        ),
        ChartAttendanceData(
          x: 'Week Off : ${punchPieData?.totalWeekoff}',
          y: punchPieData?.totalWeekoff,
        ),
        ChartAttendanceData(
          x: 'Holiday : ${punchPieData?.totalOnHoliday}',
          y: punchPieData?.totalOnHoliday,
        ),
      ],
      enableTooltip: true,
      xValueMapper: (ChartAttendanceData data, _) => data.x as String,
      yValueMapper: (ChartAttendanceData data, _) => data.y,
      dataLabelMapper: (ChartAttendanceData data, _) => data.text,
      dataLabelSettings: const DataLabelSettings(isVisible: true),
    )
  ];
}

/// Builds chart series for payroll bar chart
List<ColumnSeries<ChartSampleData, String>> buildPayrollColumnSeries(
  dynamic payrollData,
) {
  return <ColumnSeries<ChartSampleData, String>>[
    ColumnSeries<ChartSampleData, String>(
      name: "Gross",
      spacing: 0.5,
      enableTooltip: true,
      pointColorMapper: (ChartSampleData data, _) => data.pointColor,
      xValueMapper: (ChartSampleData data, _) => data.x as String,
      yValueMapper: (ChartSampleData data, _) => data.y,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      dataLabelSettings: const DataLabelSettings(
        isVisible: true,
        alignment: ChartAlignment.center,
      ),
      dataSource: <ChartSampleData>[
        ChartSampleData(
          x: 'Gross',
          y: payrollData?.gross,
          pointColor: Colors.green,
        ),
      ],
    ),
    ColumnSeries<ChartSampleData, String>(
      name: "Deduction",
      enableTooltip: true,
      spacing: 0.5,
      pointColorMapper: (ChartSampleData data, _) => data.pointColor,
      xValueMapper: (ChartSampleData data, _) => data.x as String,
      yValueMapper: (ChartSampleData data, _) => data.y,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      dataLabelSettings: const DataLabelSettings(isVisible: true),
      dataSource: <ChartSampleData>[
        ChartSampleData(
          x: 'Deduction',
          y: payrollData?.employeeSideDeduction,
          pointColor: Colors.red,
        ),
      ],
    ),
    ColumnSeries<ChartSampleData, String>(
      name: "Net",
      enableTooltip: true,
      spacing: 0.5,
      pointColorMapper: (ChartSampleData data, _) => data.pointColor,
      xValueMapper: (ChartSampleData data, _) => data.x as String,
      yValueMapper: (ChartSampleData data, _) => data.y,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      dataLabelSettings: const DataLabelSettings(isVisible: true),
      dataSource: <ChartSampleData>[
        ChartSampleData(
          x: 'Net',
          y: payrollData?.netpay,
          pointColor: Colors.yellow,
        ),
      ],
    ),
    ColumnSeries<ChartSampleData, String>(
      name: "CTC",
      enableTooltip: true,
      spacing: 1,
      pointColorMapper: (ChartSampleData data, _) => data.pointColor,
      xValueMapper: (ChartSampleData data, _) => data.x as String,
      yValueMapper: (ChartSampleData data, _) => data.y,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      dataLabelSettings: const DataLabelSettings(isVisible: true),
      dataSource: <ChartSampleData>[
        ChartSampleData(
          x: 'CTC',
          y: payrollData?.ctc,
          pointColor: Colors.blue,
        ),
      ],
    ),
  ];
}

/// Builds chart series for attendance stacked column chart
List<StackedColumnSeries<ChartSampleData, String>> buildAttendanceStackedColumnSeries(
  List<ChartSampleData> chartData,
) {
  return <StackedColumnSeries<ChartSampleData, String>>[
    StackedColumnSeries<ChartSampleData, String>(
      dataSource: chartData,
      xValueMapper: (ChartSampleData sales, _) => sales.x as String,
      yValueMapper: (ChartSampleData sales, _) => sales.Present,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      name: 'Present',
    ),
    StackedColumnSeries<ChartSampleData, String>(
      dataSource: chartData,
      xValueMapper: (ChartSampleData sales, _) => sales.x as String,
      yValueMapper: (ChartSampleData sales, _) => sales.Absent,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      name: 'Absent',
    ),
    StackedColumnSeries<ChartSampleData, String>(
      dataSource: chartData,
      xValueMapper: (ChartSampleData sales, _) => sales.x as String,
      yValueMapper: (ChartSampleData sales, _) => sales.MissPunch,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      name: 'Missing Punch',
    ),
    StackedColumnSeries<ChartSampleData, String>(
      dataSource: chartData,
      xValueMapper: (ChartSampleData sales, _) => sales.x as String,
      yValueMapper: (ChartSampleData sales, _) => sales.Leave,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      name: 'Leave',
    ),
    StackedColumnSeries<ChartSampleData, String>(
      dataSource: chartData,
      xValueMapper: (ChartSampleData sales, _) => sales.x as String,
      yValueMapper: (ChartSampleData sales, _) => sales.Holiday,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      name: 'Holiday',
    ),
    StackedColumnSeries<ChartSampleData, String>(
      dataSource: chartData,
      xValueMapper: (ChartSampleData sales, _) => sales.x as String,
      yValueMapper: (ChartSampleData sales, _) => sales.weekoff,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      name: 'Weekly Off',
    ),
    StackedColumnSeries<ChartSampleData, String>(
      dataSource: chartData,
      xValueMapper: (ChartSampleData sales, _) => sales.x as String,
      yValueMapper: (ChartSampleData sales, _) => sales.Halfday,
      dataLabelMapper: (ChartSampleData data, _) => data.text,
      name: 'Half Day',
    ),
  ];
}
