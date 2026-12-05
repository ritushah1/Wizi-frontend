class SubTaskModel {
  final bool sameAsMainTask;
  final int? compId;
  final int? branchId;
  final String? branchName;
  final String? taskName;
  final dynamic userId;
  final String? userName;
  final String? taskStageId;
  final String? taskStageName;
  String? taskDescription;
  String? taskHTMLDescription;
  final dynamic priority;
  final dynamic filename;
  final dynamic attachment;
  final dynamic extension;
  final String? startDate;
  final String? endDate;
  final String? startTime;
  final String? taskStage;
  final String? taskDataType;
  final int? taskWeightage;
  final String? allTaskStage;
  final String? hasSubTask;

  SubTaskModel({
    this.sameAsMainTask = false,
    this.compId,
    this.branchId,
    this.branchName,
    this.taskName,
    this.userId,
    this.userName,
    this.taskStageId,
    this.taskStageName,
    this.taskDescription,
    this.taskHTMLDescription,
    this.attachment,
    this.extension,
    this.filename,
    this.priority,
    this.startDate,
    this.endDate,
    this.startTime,
    this.taskStage,
    this.taskDataType,
    this.taskWeightage,
    this.allTaskStage,
    this.hasSubTask,
  });
}
