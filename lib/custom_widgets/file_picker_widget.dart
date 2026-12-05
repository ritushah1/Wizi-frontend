import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/custom_widgets/custom_camera_screen.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;

enum PickedFileSource { camera, gallery, files }

/// Result returned after the user picks a file.
class PickedFileResult {
  /// The picked file as a [File] object (null for file-picker results — use [platformFiles]).
  final File? file;

  /// The picked files as [PlatformFile] list (used when picked via FilePicker).
  final List<PlatformFile>? platformFiles;

  /// Display name of the file.
  final String fileName;

  /// The source from which the file was picked.
  final PickedFileSource source;

  const PickedFileResult({this.file, this.platformFiles, required this.fileName, required this.source});
}

/// Shows the attachment source dialog (Camera / Gallery / Files) and returns
/// a [PickedFileResult] via [onFilePicked].
///
/// Usage:
/// ```dart
/// FilePickerWidget.show(
///   context: context,
///   onFilePicked: (result) {
///     setState(() {
///       _fileName = result.fileName;
///       attachment = result.file ?? result.platformFiles;
///     });
///   },
/// );
/// ```
class FilePickerWidget {
  /// Maximum allowed file size in MB. Defaults to 5 MB.
  static const double _defaultMaxFileSizeMB = 5.0;

  /// Allowed file extensions for the file picker. Defaults to jpg/jpeg/png/pdf.
  static const List<String> _defaultExtensions = ['jpg', 'jpeg', 'png', 'pdf'];

  /// Shows the attachment source picker dialog.
  /// If only one source is enabled, it opens that source directly without showing a dialog.
  ///
  /// [showCamera]   — include Camera option (default: true)
  /// [showGallery]  — include Gallery option (default: true)
  /// [showFiles]    — include Files option (default: true)
  /// [allowedExtensions] — override allowed extensions for the file picker
  /// [maxFileSizeMB]     — override max file size (MB)
  /// [onFilePicked]      — called with the result when a file is selected
  static void show({
    required BuildContext context,
    required void Function(PickedFileResult result) onFilePicked,
    bool showCamera = true,
    bool showGallery = true,
    bool showFiles = true,
    List<String> allowedExtensions = _defaultExtensions,
    double maxFileSizeMB = _defaultMaxFileSizeMB,
  }) {
    FocusScope.of(context).unfocus();

    final int enabledOptionsCount = (showCamera ? 1 : 0) + (showGallery ? 1 : 0) + (showFiles ? 1 : 0);
    if (enabledOptionsCount == 1) {
      if (showCamera) {
        pickFromCamera(context: context, onFilePicked: onFilePicked);
        return;
      }
      if (showGallery) {
        pickFromGallery(context: context, onFilePicked: onFilePicked, maxFileSizeMB: maxFileSizeMB);
        return;
      }
      if (showFiles) {
        pickFromFiles(
          context: context,
          onFilePicked: onFilePicked,
          allowedExtensions: allowedExtensions,
          maxFileSizeMB: maxFileSizeMB,
        );
        return;
      }
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: AlertDialog(
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.cancel, color: Colors.blueAccent),
                onPressed: () => Navigator.pop(dialogContext),
              ),
            ],
          ),
          titlePadding: const EdgeInsets.symmetric(horizontal: 10.0),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
          content: Wrap(
            alignment: WrapAlignment.spaceEvenly,
            children: [
              if (showCamera)
                _SourceOption(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onTap: () async {
                    Navigator.pop(dialogContext);
                    await pickFromCamera(context: context, onFilePicked: onFilePicked);
                  },
                ),
              if (showGallery)
                _SourceOption(
                  icon: Icons.image,
                  label: 'Gallery',
                  onTap: () async {
                    Navigator.pop(dialogContext);
                    await pickFromGallery(context: context, onFilePicked: onFilePicked, maxFileSizeMB: maxFileSizeMB);
                  },
                ),
              if (showFiles)
                _SourceOption(
                  icon: Icons.insert_drive_file,
                  label: 'Files',
                  onTap: () async {
                    Navigator.pop(dialogContext);
                    await pickFromFiles(
                      context: context,
                      onFilePicked: onFilePicked,
                      allowedExtensions: allowedExtensions,
                      maxFileSizeMB: maxFileSizeMB,
                    );
                  },
                ),
              if (showFiles)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: _AllowedExtensionsLabel(extensions: allowedExtensions),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Directly open Camera picker (custom camera on Android, ImagePicker on iOS).
  static Future<void> pickFromCamera({
    required BuildContext context,
    required void Function(PickedFileResult) onFilePicked,
  }) async {
    if (Platform.isAndroid) {
      await _pickFromCustomCamera(context: context, onFilePicked: onFilePicked);
    } else {
      await _pickFromIosCamera(context: context, onFilePicked: onFilePicked);
    }
  }

  /// Directly open Gallery picker.
  static Future<void> pickFromGallery({
    required BuildContext context,
    required void Function(PickedFileResult) onFilePicked,
    double maxFileSizeMB = _defaultMaxFileSizeMB,
  }) async {
    await _pickFromGallery(context: context, onFilePicked: onFilePicked, maxFileSizeMB: maxFileSizeMB);
  }

  /// Directly open Document / File picker.
  static Future<void> pickFromFiles({
    required BuildContext context,
    required void Function(PickedFileResult) onFilePicked,
    List<String> allowedExtensions = _defaultExtensions,
    double maxFileSizeMB = _defaultMaxFileSizeMB,
  }) async {
    await _pickFromFiles(
      context: context,
      onFilePicked: onFilePicked,
      allowedExtensions: allowedExtensions,
      maxFileSizeMB: maxFileSizeMB,
    );
  }

  /// Android: opens the custom in-app camera + crop screen.
  static Future<void> _pickFromCustomCamera({
    required BuildContext context,
    required void Function(PickedFileResult) onFilePicked,
  }) async {
    try {
      if (!context.mounted) return;
      final File? result = await Navigator.push<File>(
        context,
        MaterialPageRoute(builder: (_) => const CustomCameraScreen()),
      );

      if (result == null) return;
      if (!context.mounted) return;

      PickedFileResult? resultToDeliver;
      try {
        if (!await result.exists()) {
          if (context.mounted) customToast("Image file not found");
          return;
        }

        final compressed = await _compressImage(result);
        if (!context.mounted) return;

        final ts = DateTime.now().millisecondsSinceEpoch;
        final ext = compressed.path.split('.').last.toLowerCase();
        resultToDeliver = PickedFileResult(file: compressed, fileName: 'camera_$ts.$ext', source: PickedFileSource.camera);
      } catch (e) {
        debugPrint("FilePickerWidget: custom camera processing error — $e");
        if (context.mounted) customToast("Failed to process image");
        return;
      }

      if (resultToDeliver != null) {
        try {
          onFilePicked(resultToDeliver);
        } catch (callbackError, stack) {
          debugPrint("FilePickerWidget: onFilePicked callback error — $callbackError\n$stack");
        }
      }
    } catch (e) {
      debugPrint("FilePickerWidget: custom camera error — $e");
      if (context.mounted) customToast("Failed to capture image");
    }
  }

  /// iOS: original ImagePicker camera flow.
  static Future<void> _pickFromIosCamera({
    required BuildContext context,
    required void Function(PickedFileResult) onFilePicked,
  }) async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        maxHeight: 720,
        maxWidth: 720,
        imageQuality: 50,
      );

      if (pickedFile == null) return;
      if (!context.mounted) return;

      PickedFileResult? resultToDeliver;
      try {
        final ext = pickedFile.path.split('.').last.toLowerCase();
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final cleanName = 'camera_$timestamp.$ext';

        var file = File(pickedFile.path);
        if (!await file.exists()) {
          if (context.mounted) customToast("Image file not found");
          return;
        }

        file = await _compressImage(file);
        if (!context.mounted) return;

        await Future.delayed(const Duration(milliseconds: 300));
        if (!context.mounted) return;

        resultToDeliver = PickedFileResult(file: file, fileName: cleanName, source: PickedFileSource.camera);
      } catch (fileError) {
        debugPrint("FilePickerWidget: iOS camera processing error — $fileError");
        if (context.mounted) customToast("Failed to process image");
        return;
      }

      if (resultToDeliver != null) {
        try {
          onFilePicked(resultToDeliver);
        } catch (callbackError, stack) {
          debugPrint("FilePickerWidget: onFilePicked callback error — $callbackError\n$stack");
        }
      }
    } catch (e) {
      debugPrint("FilePickerWidget: iOS camera error — $e");
      if (context.mounted) customToast("Failed to capture image");
    }
  }

  static Future<void> _pickFromGallery({
    required BuildContext context,
    required void Function(PickedFileResult) onFilePicked,
    required double maxFileSizeMB,
  }) async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return;

      if (!context.mounted) return;

      PickedFileResult? resultToDeliver;
      try {
        final file = File(pickedFile.path);

        // Verify file exists
        if (!await file.exists()) {
          if (context.mounted) customToast("File not found");
          return;
        }

        if (!_validateSize(file, maxFileSizeMB)) {
          if (context.mounted) customToast("Please select a file less than ${maxFileSizeMB.toStringAsFixed(0)} MB");
          return;
        }

        // Compress the image to reduce memory usage
        final finalFile = await _compressImage(file);

        if (!context.mounted) return;

        resultToDeliver = PickedFileResult(file: finalFile, fileName: pickedFile.name, source: PickedFileSource.gallery);
      } catch (fileError) {
        debugPrint("FilePickerWidget: gallery file processing error — $fileError");
        if (context.mounted) customToast("Failed to process image");
        return;
      }

      if (resultToDeliver != null) {
        try {
          onFilePicked(resultToDeliver);
        } catch (callbackError, stack) {
          debugPrint("FilePickerWidget: onFilePicked callback error — $callbackError\n$stack");
        }
      }
    } catch (e) {
      debugPrint("FilePickerWidget: gallery error — $e");
      if (context.mounted) customToast("Failed to pick image");
    }
  }

  static Future<void> _pickFromFiles({
    required BuildContext context,
    required void Function(PickedFileResult) onFilePicked,
    required List<String> allowedExtensions,
    required double maxFileSizeMB,
  }) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
      );
      if (result == null) return;

      if (!context.mounted) return;

      PickedFileResult? resultToDeliver;
      try {
        final file = File(result.files.single.path!);

        // Verify file exists
        if (!await file.exists()) {
          if (context.mounted) customToast("File not found");
          return;
        }

        if (!_validateSize(file, maxFileSizeMB)) {
          if (context.mounted) customToast("Please select a file less than ${maxFileSizeMB.toStringAsFixed(0)} MB");
          return;
        }

        if (!context.mounted) return;

        resultToDeliver = PickedFileResult(
          file: file,
          platformFiles: result.files,
          fileName: result.files.single.name,
          source: PickedFileSource.files,
        );
      } catch (fileError) {
        debugPrint("FilePickerWidget: file picker processing error — $fileError");
        if (context.mounted) customToast("Failed to process file");
        return;
      }

      if (resultToDeliver != null) {
        try {
          onFilePicked(resultToDeliver);
        } catch (callbackError, stack) {
          debugPrint("FilePickerWidget: onFilePicked callback error — $callbackError\n$stack");
        }
      }
    } catch (e) {
      debugPrint("FilePickerWidget: file picker error — $e");
      if (context.mounted) customToast("Failed to pick document");
    }
  }

  static bool _validateSize(File file, double maxMB) {
    final sizeMB = file.lengthSync() / (1024 * 1024);
    return sizeMB <= maxMB;
  }

  /// Compress an image file to reduce memory usage.
  /// Uses [getTemporaryDirectory] which works correctly on both iOS and Android.
  static Future<File> _compressImage(File file) async {
    try {
      // First, ensure the file is in a supported format (jpg, jpeg, png)
      // This handles HEIC/HEIF from iOS and other unsupported formats
      final path = file.path.toLowerCase();
      File processedFile = file;

      // If not a standard image format, convert it first
      if (!path.endsWith(".jpg") && !path.endsWith(".jpeg") && !path.endsWith(".png")) {
        debugPrint("FilePickerWidget: converting unsupported format to JPG...");
        // Note: This requires the 'image' package which is already in pubspec.yaml
        final bytes = await file.readAsBytes();
        final decoded = img.decodeImage(bytes);

        if (decoded != null) {
          final jpgBytes = img.encodeJpg(decoded, quality: 90);
          final dir = await getTemporaryDirectory();
          final convertedPath = '${dir.path}/converted_${DateTime.now().millisecondsSinceEpoch}.jpg';
          processedFile = await File(convertedPath).writeAsBytes(jpgBytes);
          debugPrint("FilePickerWidget: converted to JPG → ${processedFile.path}");
        }
      }

      // Now compress the image
      final dir = await getTemporaryDirectory();
      final targetPath = '${dir.path}/img_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final result = await FlutterImageCompress.compressAndGetFile(
        processedFile.absolute.path,
        targetPath,
        quality: 70,
        minHeight: 720,
        minWidth: 720,
        format: CompressFormat.jpeg,
      );

      if (result != null) {
        final compressed = File(result.path);
        if (await compressed.exists()) {
          debugPrint("FilePickerWidget: compressed → ${compressed.path}");
          return compressed;
        }
      }
    } catch (e) {
      debugPrint("FilePickerWidget: compression error — $e");
    }
    // Fall back to original if anything goes wrong
    return file;
  }
}

// ---------------------------------------------------------------------------
// Internal helper widget for each source option tile
// ---------------------------------------------------------------------------

class _SourceOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SourceOption({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: MediaQuery.of(context).size.height * 0.050, color: Colors.blue),
          Text(label),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Ready-made upload UI card — drop-in replacement for _buildUploadUI()
// ---------------------------------------------------------------------------

/// A self-contained upload card that shows an upload button when no file is
/// selected, and a file chip with a delete button when one is.
///
/// Usage:
/// ```dart
/// FileUploadCard(
///   title: 'Upload Aadhar Front',
///   fileName: _fileName,
///   onUploadTap: () => FilePickerWidget.show(
///     context: context,
///     onFilePicked: (result) => setState(() {
///       _fileName  = result.fileName;
///       attachment = result.file ?? result.platformFiles;
///     }),
///   ),
///   onRemove: () => setState(() {
///     _fileName  = null;
///     attachment = null;
///   }),
/// )
/// ```
class FileUploadCard extends StatelessWidget {
  final String title;
  final String? fileName;
  final VoidCallback onUploadTap;
  final VoidCallback onRemove;

  /// Optional — if provided, shows an eye icon that calls this when tapped.
  final VoidCallback? onView;

  const FileUploadCard({
    super.key,
    required this.title,
    required this.fileName,
    required this.onUploadTap,
    required this.onRemove,
    this.onView,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: setTitleStyle(context)),
          const SizedBox(height: 12),
          if (fileName == null)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onUploadTap,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  foregroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                icon: const Icon(Icons.upload_file, size: 20, color: Colors.white),
                label: Text('Upload Document', style: setButtonTextStyle(context)),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.primaryColor.withOpacity(0.5)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.file_present, color: AppColors.primaryColor),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      fileName!,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (onView != null)
                    IconButton(
                      icon: const Icon(Icons.remove_red_eye_outlined, color: AppColors.primaryColor),
                      onPressed: onView,
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.only(right: 8),
                    ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: onRemove,
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Internal helper — shows the allowed extensions hint inside the dialog
// ---------------------------------------------------------------------------

class _AllowedExtensionsLabel extends StatelessWidget {
  final List<String> extensions;

  const _AllowedExtensionsLabel({required this.extensions});

  @override
  Widget build(BuildContext context) {
    return Text('(${extensions.map((e) => '.$e').join(', ')})', style: setTitleStyle(context));
  }
}
