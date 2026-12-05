import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/custom_widgets/file_picker_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/attendance/punch_custom_form/punch_custom_form_model.dart';
import 'package:hrms/network/api_response_handler.dart';
import 'package:hrms/network/network.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Simple result wrapper returned by [PunchService.submit].
///
/// Check [success] to know if the punch worked.
/// If [success] is false, [message] contains the human-readable error.
class PunchResult {
  final bool success;
  final String message;

  const PunchResult._({required this.success, required this.message});

  factory PunchResult.ok() => const PunchResult._(success: true, message: '');

  factory PunchResult.error(String message) =>
      PunchResult._(success: false, message: message);
}

/// Handles the punch in / out API call.
///
/// Pass in a pre-fetched [position] (from HomeScreenProvider) so this class
/// does not need a BuildContext. No dialogs, no setState — fully testable.
class PunchService {
  static String _punchUrl =
      '${AppColors.baseURL}attendanceApi/v1/webMobileAttendanceApi';

  Future<PunchResult> submit({
    required String direction,
    required bool newPunchIn,
    required Position position,
    dynamic image,            // File? — selfie photo
    String remark = '',
    String? attachmentFileName,
    dynamic attachment,       // File? — document attachment
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userid') ?? '';



      final gps =
          await Geolocator.isLocationServiceEnabled() ? 'on' : 'off';
      final battery = await getBatteryPercentLevel();
      final device = await getDeviceName();
      final wifi = await checkWifiOrMobileDataStatus() ? 'on' : 'off';
      final address = await getAddressFromLatLong(
        position.latitude,
        position.longitude,
      );
      final accuracy =
          double.parse(position.accuracy.toStringAsFixed(1));

      var request = http.MultipartRequest('POST', Uri.parse(_punchUrl));
      await Network.applyCommonHeaders(request);

      request.fields['userMasterID'] = userId;
      request.fields['direction'] = direction;
      request.fields['newpunchin'] = newPunchIn ? 'true' : 'false';
      request.fields['attendnaceFrom'] = 'mobile';
      request.fields['longitude'] = position.longitude.toString();
      request.fields['latitude'] = position.latitude.toString();
      request.fields['address'] = address;
      request.fields['createBy'] = userId;
      request.fields['createByIp'] = 'unknown';

      // Add selfie photo as multipart file
      if (image != null && image != '') {
        final f = image as File;
        if (f.existsSync()) {
          final bytes = f.readAsBytesSync();
          final filename = f.path.split('/').last.split('\\').last;
          final ext = filename.split('.').last.toLowerCase();
          final mime = _mimeType(ext);
          request.files.add(
            http.MultipartFile.fromBytes(
              'photo',
              bytes,
              filename: filename.isNotEmpty ? filename : 'photo.jpg',
              contentType: MediaType.parse(
                mime.startsWith('image/') ? mime : 'image/jpeg',
              ),
            ),
          );
        }
      }

      // Add attachment as multipart file (binary) instead of base64
      if (attachment != null && attachment != '') {
        File? attFile;
        if (attachment is File) {
          attFile = attachment;
        } else if (attachment is String && attachment.isNotEmpty) {
          attFile = File(attachment);
        }
        if (attFile != null && attFile.existsSync()) {
          final bytes = attFile.readAsBytesSync();
          final filename = (attachmentFileName != null && attachmentFileName.isNotEmpty)
              ? attachmentFileName
              : attFile.path.split('/').last.split('\\').last;
          final ext = filename.split('.').last.toLowerCase();
          final mime = _mimeType(ext);
          request.files.add(
            http.MultipartFile.fromBytes(
              'attachment',
              bytes,
              filename: filename.isNotEmpty ? filename : 'attachment',
              contentType: MediaType.parse(mime),
            ),
          );
        }
      }

      if (attachmentFileName != null && attachmentFileName.isNotEmpty) {
        request.fields['attachmentFileName'] = attachmentFileName;
      }
      request.fields['battery'] = battery.toString();
      request.fields['gps'] = gps;
      request.fields['wifi'] = wifi;
      request.fields['mobilename'] = device;

      if (remark.trim().isNotEmpty) {
        request.fields['remarks'] = remark;
      }

      final logFields = Map<String, String>.from(request.fields);
      debugPrint('========== [PUNCH SUBMIT PAYLOAD] ==========');
      debugPrint('URL: $_punchUrl');
      debugPrint('Fields: ${jsonEncode(logFields)}');
      debugPrint('Files: ${request.files.map((f) => '${f.field}: ${f.filename} (${f.length} bytes)').toList()}');
      debugPrint('============================================');

      final streamedResponse =
          await request.send().timeout(const Duration(seconds: 100));
      final response = await http.Response.fromStream(streamedResponse);
      ApiResponseHandler.handleResponse(response, url: _punchUrl);

      debugPrint('========== [PUNCH SUBMIT RESPONSE] =========');
      debugPrint('Status: ${response.statusCode}');
      debugPrint('Body: ${response.body}');
      debugPrint('============================================');

      final json = jsonDecode(response.body) as Map<String, dynamic>;

      if (json['status'] == 200) {
        return PunchResult.ok();
      }

      return PunchResult.error(
        (json['message'] as String?) ?? AppColors.baseError,
      );
    } on TimeoutException {
      return PunchResult.error('Request timed out. Please try again.');
    } catch (e) {
      debugPrint('[PunchService] $e');
      return PunchResult.error(AppColors.baseError);
    }
  }

  Future<PunchResult> submitCustomForm({
    required String direction,
    required bool newPunchIn,
    required Position? position,
    dynamic image,
    String remark = '',
    required String formId,
    required List<PunchCustomFormField> fields,
    required Map<String, dynamic> fieldValues,
    required Map<String, PickedFileResult?> fileValues,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userid') ?? '';



      final gps = await Geolocator.isLocationServiceEnabled() ? 'on' : 'off';
      final battery = await getBatteryPercentLevel();
      final device = await getDeviceName();
      final wifi = await checkWifiOrMobileDataStatus() ? 'on' : 'off';
      Position? currentPos = position;
      if (currentPos == null) {
        try {
          currentPos = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.best,
          ).timeout(const Duration(seconds: 30));
        } catch (_) {}
      }
      final address = currentPos != null
          ? await getAddressFromLatLong(
              currentPos.latitude,
              currentPos.longitude,
            )
          : '';
      final accuracy = currentPos != null
          ? double.parse(currentPos.accuracy.toStringAsFixed(1))
          : 0.0;

      var request = http.MultipartRequest('POST', Uri.parse(_punchUrl));
      await Network.applyCommonHeaders(request);

      request.fields['userMasterID'] = userId;

      request.fields['direction'] = direction;
      request.fields['newpunchin'] = newPunchIn ? 'true' : 'false';
      request.fields['attendnaceFrom'] = 'mobile';
      request.fields['longitude'] = currentPos?.longitude.toString() ?? '';
      request.fields['latitude'] = currentPos?.latitude.toString() ?? '';
      request.fields['address'] = address;
      request.fields['createBy'] = userId;
      request.fields['createByIp'] = 'unknown';
      request.fields['battery'] = battery.toString();
      request.fields['gps'] = gps;
      request.fields['wifi'] = wifi;
      request.fields['mobilename'] = device;
      request.fields['remarks'] = remark;

      // Add selfie photo as multipart file
      if (image != null && image != '') {
        final f = image as File;
        if (f.existsSync()) {
          final bytes = f.readAsBytesSync();
          final filename = f.path.split('/').last.split('\\').last;
          final ext = filename.split('.').last.toLowerCase();
          final mime = _mimeType(ext);
          request.files.add(
            http.MultipartFile.fromBytes(
              'photo',
              bytes,
              filename: filename.isNotEmpty ? filename : 'photo.jpg',
              contentType: MediaType.parse(
                mime.startsWith('image/') ? mime : 'image/jpeg',
              ),
            ),
          );
        }
      }

      request.fields['punchInOutCustomizeFormID'] = formId;

      for (int i = 0; i < fields.length; i++) {
        final field = fields[i];
        final fieldNum = i + 1;
        final fieldId = field.punchInOutCustomizeFieldsID ?? '';
        final fieldIndex = field.index ?? fieldNum.toString();

        request.fields['customizeFieldId$fieldNum'] = fieldId;
        request.fields['customizeIndex$fieldNum'] = fieldIndex;
        request.fields['customizeFieldLabel$fieldNum'] = field.fieldLabel ?? '';
        request.fields['customizeFieldType$fieldNum'] = field.inputType ?? '';

        if (field.inputType == 'file') {
          final picked = fileValues[fieldId];
          if (picked != null &&
              (picked.file != null ||
                  (picked.platformFiles != null && picked.platformFiles!.isNotEmpty))) {
            List<int>? bytes;
            String fileName = picked.fileName;
            if (picked.file != null) {
              bytes = picked.file!.readAsBytesSync();
            } else if (picked.platformFiles != null && picked.platformFiles!.isNotEmpty) {
              final pf = picked.platformFiles!.first;
              if (pf.bytes != null) {
                bytes = pf.bytes;
              } else if (pf.path != null) {
                bytes = File(pf.path!).readAsBytesSync();
              }
            }

            if (bytes != null) {
              final ext = fileName.split('.').last.toLowerCase();
              final mimeType = _mimeType(ext);
              request.files.add(
                http.MultipartFile.fromBytes(
                  'attendanceCustomizeFieldAttachment',
                  bytes,
                  filename: fileName,
                  contentType: MediaType.parse(mimeType),
                ),
              );
              request.fields['hascustomizeFieldAttachment_$fieldIndex'] = 'true';
            } else {
              request.fields['hascustomizeFieldAttachment_$fieldIndex'] = 'false';
            }
          } else {
            request.fields['hascustomizeFieldAttachment_$fieldIndex'] = 'false';
          }
        } else if (field.inputType == 'checkbox') {
          final val = fieldValues[fieldId];
          if (val is List) {
            request.fields['customizeFieldValue$fieldNum'] = val.join(',  ');
          } else {
            request.fields['customizeFieldValue$fieldNum'] = val?.toString() ?? '';
          }
        } else {
          final val = fieldValues[fieldId];
          request.fields['customizeFieldValue$fieldNum'] = val?.toString() ?? '';
        }
      }

      debugPrint('======= [CUSTOM PUNCH SUBMIT PAYLOAD] =======');
      debugPrint('URL: $_punchUrl');
      debugPrint('Fields: ${jsonEncode(request.fields)}');
      debugPrint('Files: ${request.files.map((f) => '${f.field}: ${f.filename} (${f.length} bytes)').toList()}');
      debugPrint('============================================');

      final streamedResponse =
          await request.send().timeout(const Duration(seconds: 100));
      final response = await http.Response.fromStream(streamedResponse);
      ApiResponseHandler.handleResponse(response, url: _punchUrl);

      debugPrint('======= [CUSTOM PUNCH SUBMIT RESPONSE] ======');
      debugPrint('Status: ${response.statusCode}');
      debugPrint('Body: ${response.body}');
      debugPrint('============================================');

      final json = jsonDecode(response.body) as Map<String, dynamic>;

      if (json['status'] == 200) {
        return PunchResult.ok();
      }

      return PunchResult.error(
        (json['message'] as String?) ?? AppColors.baseError,
      );
    } on TimeoutException {
      return PunchResult.error('Request timed out. Please try again.');
    } catch (e) {
      debugPrint('[PunchService] $e');
      return PunchResult.error(AppColors.baseError);
    }
  }

  String _mimeType(String ext) {
    switch (ext) {
      case 'pdf':
        return 'application/pdf';
      case 'doc':
        return 'application/msword';
      case 'docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      default:
        return 'application/octet-stream';
    }
  }
}
