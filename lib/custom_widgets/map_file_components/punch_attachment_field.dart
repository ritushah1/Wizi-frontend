import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/map_file_components/attachment_selection_screen.dart';

class PunchAttachmentField extends StatelessWidget {
  final String? attachmentFileName;
  final dynamic attachment;
  final StateSetter dialogState;

  /// Called when the user picks or changes the attachment.
  final void Function(String fileName, dynamic attachment) onAttachmentPicked;

  /// Called when the user removes the attachment.
  final VoidCallback onAttachmentRemoved;

  const PunchAttachmentField({
    Key? key,
    required this.attachmentFileName,
    required this.attachment,
    required this.dialogState,
    required this.onAttachmentPicked,
    required this.onAttachmentRemoved,
  }) : super(key: key);

  bool _isImageFile(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png'].contains(ext);
  }

  Widget _getFileIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    IconData iconData;
    Color iconColor;

    switch (ext) {
      case 'pdf':
        iconData = Icons.picture_as_pdf;
        iconColor = Colors.red;
        break;
      case 'doc':
      case 'docx':
        iconData = Icons.description;
        iconColor = Colors.blue;
        break;
      case 'jpg':
      case 'jpeg':
      case 'png':
        iconData = Icons.image;
        iconColor = Colors.green;
        break;
      default:
        iconData = Icons.insert_drive_file;
        iconColor = Colors.grey;
    }

    return Icon(iconData, color: iconColor, size: 24);
  }

  Future<void> _showAttachmentPicker(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AttachmentSelectionScreen(
          initialFileName: attachmentFileName,
          initialAttachment: attachment,
        ),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      onAttachmentPicked(result['fileName'], result['attachment']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Attachment', style: setTitleStyle(context)),
          const SizedBox(height: 8),
          if (attachmentFileName == null)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _showAttachmentPicker(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                icon: const Icon(Icons.attach_file, size: 20, color: Colors.white),
                label: Text(
                  'Add Attachment',
                  style: setButtonTextStyle(context),
                ),
              ),
            )
          else
            InkWell(
              onTap: () => _showAttachmentPicker(context),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.primaryColor.withOpacity(0.5)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    if (_isImageFile(attachmentFileName!)) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: attachment is File
                            ? Image.file(
                                attachment as File,
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                width: 40,
                                height: 40,
                                color: Colors.grey[300],
                                child: const Icon(Icons.image, size: 20),
                              ),
                      ),
                      const SizedBox(width: 10),
                    ] else ...[
                      _getFileIcon(attachmentFileName!),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: Text(
                        attachmentFileName!,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: onAttachmentRemoved,
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
