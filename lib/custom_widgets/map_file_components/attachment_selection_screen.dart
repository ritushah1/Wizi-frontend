import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class AttachmentSelectionScreen extends StatefulWidget {
  final String? initialFileName;
  final dynamic initialAttachment;

  const AttachmentSelectionScreen({
    super.key,
    this.initialFileName,
    this.initialAttachment,
  });

  @override
  State<AttachmentSelectionScreen> createState() => _AttachmentSelectionScreenState();
}

class _AttachmentSelectionScreenState extends State<AttachmentSelectionScreen> {
  String? _fileName;
  dynamic _attachment;

  @override
  void initState() {
    super.initState();
    _fileName = widget.initialFileName;
    _attachment = widget.initialAttachment;
  }

  Future<void> _pickFromCamera() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        maxHeight: 720,
        maxWidth: 720,
        imageQuality: 50,
      );

      if (pickedFile == null) return;
      if (!mounted) return;

      try {
        final ext = pickedFile.path.split('.').last.toLowerCase();
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final cleanName = 'camera_$timestamp.$ext';

        var file = File(pickedFile.path);
        if (!await file.exists()) {
          if (mounted) customToast("Image file not found");
          return;
        }

        file = await _compressImage(file);

        if (!mounted) return;

        setState(() {
          _fileName = cleanName;
          _attachment = file;
        });
      } catch (e) {
        debugPrint("Camera error: $e");
        if (mounted) customToast("Failed to process image");
      }
    } catch (e) {
      debugPrint("Camera error: $e");
      if (mounted) customToast("Failed to capture image");
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return;
      if (!mounted) return;

      try {
        final file = File(pickedFile.path);

        if (!await file.exists()) {
          if (mounted) customToast("File not found");
          return;
        }

        if (!_validateSize(file, 5.0)) {
          if (mounted) customToast("Please select a file less than 5 MB");
          return;
        }

        final finalFile = await _compressImage(file);

        if (!mounted) return;

        setState(() {
          _fileName = pickedFile.name;
          _attachment = finalFile;
        });
      } catch (e) {
        debugPrint("Gallery error: $e");
        if (mounted) customToast("Failed to process image");
      }
    } catch (e) {
      debugPrint("Gallery error: $e");
      if (mounted) customToast("Failed to pick image");
    }
  }

  Future<void> _pickFromFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png', 'doc', 'docx'],
      );
      if (result == null) return;
      if (!mounted) return;

      try {
        final file = File(result.files.single.path!);

        if (!await file.exists()) {
          if (mounted) customToast("File not found");
          return;
        }

        if (!_validateSize(file, 5.0)) {
          if (mounted) customToast("Please select a file less than 5 MB");
          return;
        }

        if (!mounted) return;

        setState(() {
          _fileName = result.files.single.name;
          _attachment = file;
        });
      } catch (e) {
        debugPrint("File picker error: $e");
        if (mounted) customToast("Failed to process file");
      }
    } catch (e) {
      debugPrint("File picker error: $e");
      if (mounted) customToast("Failed to pick document");
    }
  }

  bool _validateSize(File file, double maxMB) {
    final sizeMB = file.lengthSync() / (1024 * 1024);
    return sizeMB <= maxMB;
  }

  Future<File> _compressImage(File file) async {
    try {
      final dir = await getTemporaryDirectory();
      final targetPath = '${dir.path}/img_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 70,
        minHeight: 720,
        minWidth: 720,
        format: CompressFormat.jpeg,
      );

      if (result != null) {
        final compressed = File(result.path);
        if (await compressed.exists()) {
          return compressed;
        }
      }
    } catch (e) {
      debugPrint("Compression error: $e");
    }
    return file;
  }

  Widget _getFileIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    IconData iconData;
    Color iconColor;

    switch (ext) {
      case 'pdf':
        iconData = Icons.picture_as_pdf_rounded;
        iconColor = Colors.redAccent;
        break;
      case 'doc':
      case 'docx':
        iconData = Icons.description_rounded;
        iconColor = Colors.blueAccent;
        break;
      case 'jpg':
      case 'jpeg':
      case 'png':
        iconData = Icons.image_rounded;
        iconColor = Colors.teal;
        break;
      default:
        iconData = Icons.insert_drive_file_rounded;
        iconColor = Colors.grey;
    }

    return Icon(iconData, color: iconColor, size: 48);
  }

  bool _isImageFile(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png'].contains(ext);
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Attachment',
          style: setAppBarStyle(context),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: _attachment != null
            ? [
                setActionIconStyle(
                  context,
                  icon: Icons.done,
                  onTap: () {
                    Navigator.pop(context, {
                      'fileName': _fileName,
                      'attachment': _attachment,
                    });
                  },
                )
              ]
            : null,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Select Attachment Source',
                style: setBigTitleStyle1(context).copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 16),

              // Source Options Selection Grid/Row
              Row(
                children: [
                  Expanded(
                    child: _buildSourceOption(
                      icon: Icons.camera_enhance_rounded,
                      label: 'Camera',
                      onTap: _pickFromCamera,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildSourceOption(
                      icon: Icons.photo_library_rounded,
                      label: 'Gallery',
                      onTap: _pickFromGallery,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildSourceOption(
                      icon: Icons.folder_rounded,
                      label: 'Files',
                      onTap: _pickFromFiles,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Supported formats badge style
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '( JPG, JPEG, PNG, PDF, DOC, DOCX )',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),

              // Dynamic Preview / Empty States
              Text(
                'Attachment Preview',
                style: setTitleStyle(context).copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 12),

              Expanded(
                child: _fileName != null ? SingleChildScrollView(child: _buildPreviewCard()) : _buildEmptyState(),
              ),
            ],
          ),
        ), // Close Padding
      ), // Close SafeArea
    ); // Close Scaffold
  }

  Widget _buildPreviewCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 2,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Preview Module (Image / Doc Icon Box)
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: _isImageFile(_fileName!)
                ? (_attachment is File
                    ? Image.file(
                        _attachment as File,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        height: 220,
                        color: Colors.grey[100],
                        child: const Icon(Icons.image, size: 64, color: Colors.grey),
                      ))
                : Container(
                    height: 160,
                    color: Colors.grey[50],
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _getFileIcon(_fileName!),
                        const SizedBox(height: 8),
                        Text(
                          _fileName!.split('.').last.toUpperCase(),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[600],
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),

          // Bottom Descriptor & Delete Row
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _fileName!,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                Material(
                  color: Colors.red[50],
                  shape: const CircleBorder(),
                  child: IconButton(
                    // dense: true,
                    icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 22),
                    onPressed: () {
                      setState(() {
                        _fileName = null;
                        _attachment = null;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!, width: 1.5),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.file_upload_outlined,
                  size: 44,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'No attachment selected',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Choose an option above to select a file',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSourceOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 28,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
