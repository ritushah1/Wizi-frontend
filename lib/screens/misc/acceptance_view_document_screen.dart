import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/models/base_model.dart';
import 'package:hrms/network/network.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:docx_file_viewer/docx_file_viewer.dart';

class AcceptanceViewDocumentScreen extends StatefulWidget {
  final String url;
  final String doc;
  final String title;
  final String documentId;
  final bool isAlreadyAccepted;

  const AcceptanceViewDocumentScreen({
    super.key,
    required this.url,
    required this.doc,
    required this.title,
    required this.documentId,
    this.isAlreadyAccepted = false,
  });

  @override
  State<AcceptanceViewDocumentScreen> createState() => _AcceptanceViewDocumentScreenState();
}

class _AcceptanceViewDocumentScreenState extends State<AcceptanceViewDocumentScreen> with WidgetsBindingObserver {
  final Completer<PDFViewController> _controller = Completer<PDFViewController>();

  // Download state
  File? _file;
  Uint8List? _docxBytes;
  bool _downloading = true;
  String _downloadError = '';

  // PDF state
  int? _totalPages = 0;
  int? _currentPage = 0;
  bool _pdfLoading = false;
  bool _pdfRenderFailed = false;

  // DOCX native viewer state
  bool _docxViewerFailed = false;
  bool _docxScrolledToEnd = false;
  final ScrollController _docxScrollController = ScrollController();

  // Word doc (legacy .doc) — external open state
  bool _docHasBeenOpened = false;
  bool _docReadConfirmed = false;

  // Acceptance Checkbox & Button State
  bool _isAcceptedChecked = false;
  bool _isAccepting = false;

  // ──────────────────────────────────────────────
  // File type helpers
  // ──────────────────────────────────────────────
  String get _extension => widget.doc.split('.').last.toLowerCase();
  bool get _isImage => ['jpg', 'jpeg', 'png'].contains(_extension);
  bool get _isDocx => _extension == 'docx';
  bool get _isLegacyDoc => _extension == 'doc';

  // Use native viewer for .docx, external fallback for .doc or if viewer fails
  bool get _useNativeDocxViewer => _isDocx && !_docxViewerFailed;
  bool get _useExternalFallback => _isLegacyDoc || (_isDocx && _docxViewerFailed);

  // ──────────────────────────────────────────────
  // PDF: unlock checkbox when user reaches last page
  // ──────────────────────────────────────────────
  bool get _pdfFullyRead =>
      _totalPages != null && _totalPages! > 0 && _currentPage != null && _currentPage! >= _totalPages! - 1;

  bool get _hasLoadError => _downloadError.isNotEmpty || _pdfRenderFailed;

  // ──────────────────────────────────────────────
  // Overall: is the checkbox unlocked?
  // ──────────────────────────────────────────────
  bool get _checkboxUnlocked {
    if (widget.isAlreadyAccepted) return true;
    if (_hasLoadError) return true; // don't block user if document won't load
    if (_isImage) return true;
    if (_useNativeDocxViewer) return _docxScrolledToEnd;
    if (_useExternalFallback) return _docReadConfirmed;
    // PDF
    return _pdfFullyRead;
  }

  // ──────────────────────────────────────────────
  // Lifecycle
  // ──────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _docxScrollController.addListener(_onDocxScroll);
    // Pre-check and unlock if already accepted
    if (widget.isAlreadyAccepted) {
      _isAcceptedChecked = true;
    }
    _downloadFile();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _docxScrollController.removeListener(_onDocxScroll);
    _docxScrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // When the user returns from the external Word viewer, prompt them.
    if (state == AppLifecycleState.resumed && _useExternalFallback && _docHasBeenOpened && !_docReadConfirmed) {
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) _showDocReadConfirmationDialog();
      });
    }
  }

  // ──────────────────────────────────────────────
  // DOCX scroll tracking
  // ──────────────────────────────────────────────
  void _onDocxScroll() {
    if (_docxScrolledToEnd) return;
    final pos = _docxScrollController.position;
    if (pos.maxScrollExtent > 0 && pos.pixels >= pos.maxScrollExtent - 50) {
      setState(() => _docxScrolledToEnd = true);
    }
  }

  // ──────────────────────────────────────────────
  // Download helpers
  // ──────────────────────────────────────────────
  Future<void> _downloadFile() async {
    try {
      if (_isImage) {
        setState(() => _downloading = false);
        return;
      }

      final response = await http.get(Uri.parse(widget.url));
      if (response.statusCode != 200) {
        throw Exception('Failed to load file (${response.statusCode})');
      }

      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/${widget.url.split('/').last}');
      await file.writeAsBytes(response.bodyBytes, flush: true);

      if (mounted) {
        setState(() {
          _file = file;
          _docxBytes = response.bodyBytes;
          _downloading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _downloadError = e.toString();
          _downloading = false;
        });
      }
    }
  }

  Future<void> _retryDownload() async {
    setState(() {
      _downloadError = '';
      _downloading = true;
      _pdfRenderFailed = false;
      _pdfLoading = false;
    });
    await _downloadFile();
  }

  // ──────────────────────────────────────────────
  // Word: open natively + set flag (fallback)
  // ──────────────────────────────────────────────
  Future<void> _openOfficeDoc() async {
    if (_file == null) return;
    try {
      await OpenFile.open(_file!.path);
      if (mounted) setState(() => _docHasBeenOpened = true);
    } catch (e) {
      customToast('Could not open document: $e');
    }
  }

  // ──────────────────────────────────────────────
  // Word: confirmation dialog shown on app resume
  // ──────────────────────────────────────────────
  Future<void> _showDocReadConfirmationDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        title: Row(
          children: [
            Icon(Icons.menu_book_rounded, color: AppColors.primaryColor, size: 26),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Did you finish reading?',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        content: const Text(
          'Have you fully reviewed this policy document? You must read it completely before you can confirm.',
          style: TextStyle(fontSize: 14, height: 1.5, color: Colors.black54),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx, false),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.grey.shade700,
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text('Not Yet'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              elevation: 0,
            ),
            child: const Text('Yes, I Have Read It'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _docReadConfirmed = true);
    }
  }

  // ──────────────────────────────────────────────
  // API: accept document
  // ──────────────────────────────────────────────
  Future<void> _acceptDocument(BuildContext context) async {
    if (!_isAcceptedChecked || _isAccepting) return;

    setState(() => _isAccepting = true);

    try {
      final url = '${AppColors.baseURL}orgDocumentAcceptance/v1/acceptOrgDocument';

      final response = await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode({'policyDocumentID': widget.documentId}),
        fromJson: (json) => BaseModel.fromJson(json),
        passedCurrentPermission: "",
      );

      if (response.status == 200) {
        if (context.mounted) {
          customToast('Document marked as read successfully');
          Navigator.pop(context, true);
        }
      } else {
        throw Exception(response.message ?? 'Failed to mark document as read');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isAccepting = false);
        customToast('Error: ${e.toString()}');
      }
    }
  }

  // ──────────────────────────────────────────────
  // Build
  // ──────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: setAppBarStyle(context)),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: _buildBody(context),
      bottomNavigationBar: (_downloading || widget.isAlreadyAccepted)
          ? null
          : SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Colors.grey.shade200)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ── Lock hint ─────────────────────────────────────────────────
                    if (!_checkboxUnlocked) _buildReadHint(),

                    // ── Acceptance Checkbox ────────────────────────────────────────
                    AnimatedOpacity(
                      opacity: _checkboxUnlocked ? 1.0 : 0.35,
                      duration: const Duration(milliseconds: 300),
                      child: AbsorbPointer(
                        absorbing: !_checkboxUnlocked,
                        child: InkWell(
                          onTap: () {
                            if (_checkboxUnlocked) {
                              setState(() => _isAcceptedChecked = !_isAcceptedChecked);
                            }
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 24,
                                width: 24,
                                child: Checkbox(
                                  value: _isAcceptedChecked,
                                  onChanged: _checkboxUnlocked
                                      ? (val) => setState(() => _isAcceptedChecked = val ?? false)
                                      : null,
                                  activeColor: AppColors.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'I have read and understood the terms of this policy document.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey.shade700,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // ── Accept & Continue Button ───────────────────────────────────
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: widget.isAlreadyAccepted
                            ? () => Navigator.pop(context)
                            : (_isAcceptedChecked && !_isAccepting)
                                ? () => _acceptDocument(context)
                                : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.isAlreadyAccepted ? Colors.green.shade600 : AppColors.primaryColor,
                          disabledBackgroundColor: Colors.grey.shade300,
                          foregroundColor: Colors.white,
                          disabledForegroundColor: Colors.grey.shade500,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: _isAccepting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : Text(
                                widget.isAlreadyAccepted ? 'Already Read' : 'Mark as Read',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // ── Read hint strip ──────────────────────────────────────────────────────
  Widget _buildReadHint() {
    String message;
    IconData icon;

    if (_useNativeDocxViewer) {
      message = 'Scroll to the bottom of the document to unlock confirmation.';
      icon = Icons.swipe_down_rounded;
    } else if (_useExternalFallback) {
      if (!_docHasBeenOpened) {
        message = 'Open the document and finish reading to unlock confirmation.';
        icon = Icons.lock_outline_rounded;
      } else {
        message = 'Return here after reading to confirm you have finished.';
        icon = Icons.hourglass_top_rounded;
      }
    } else {
      // PDF
      final current = (_currentPage ?? 0) + 1;
      final total = _totalPages ?? 0;
      message = total > 0
          ? 'Scroll to the last page to unlock confirmation. (Page $current of $total)'
          : 'Scroll to the last page to unlock confirmation.';
      icon = Icons.swipe_down_rounded;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber.shade800, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 12,
                color: Colors.amber.shade900,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // Body builders
  // ──────────────────────────────────────────────
  Widget _buildBody(BuildContext context) {
    if (_downloading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Loading document...'),
          ],
        ),
      );
    }

    if (_downloadError.isNotEmpty) {
      return _buildErrorState(
        icon: Icons.cloud_off_rounded,
        title: 'Failed to Load Document',
        message: 'The document could not be downloaded. This may be due to a network issue or an invalid file path.',
        onRetry: _retryDownload,
      );
    }

    if (_isImage) return _buildImageViewer(context);
    if (_useNativeDocxViewer) return _buildNativeDocxViewer();
    if (_useExternalFallback) return _buildExternalFallbackViewer();
    return _buildPdfViewer();
  }

  Widget _buildImageViewer(BuildContext context) {
    return Center(
      child: InteractiveViewer(
        child: Image.network(
          widget.url,
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return const Center(child: CircularProgressIndicator());
          },
          errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.broken_image, size: 64)),
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────
  // DOCX: Native in-app viewer with scroll tracking
  // ──────────────────────────────────────────────
  Widget _buildNativeDocxViewer() {
    if (_docxBytes == null) {
      return const Center(child: Text('Document data not available.'));
    }

    return Column(
      children: [
        // Scroll-to-end success banner
        if (_docxScrolledToEnd)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            color: Colors.green.shade50,
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green.shade600, size: 18),
                const SizedBox(width: 8),
                Text(
                  'You have scrolled to the end of the document.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (!_docxScrolledToEnd && notification.metrics.maxScrollExtent > 0) {
                if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 50) {
                  setState(() => _docxScrolledToEnd = true);
                }
              }
              return false;
            },
            child: DocxView(
              file: _file!,
              config: DocxViewConfig(
                enableSearch: false,
                enableZoom: true,
                pageMode: DocxPageMode.continuous,
                backgroundColor: Colors.white,
              ),
              onError: (error) {
                // Fallback to external viewer if DocxView fails
                debugPrint('DocxView error: $error');
                if (mounted) {
                  setState(() => _docxViewerFailed = true);
                }
              },
              onLoaded: () {
                debugPrint('DOCX document loaded successfully');
              },
            ),
          ),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────
  // External fallback viewer (for .doc or failed .docx)
  // ──────────────────────────────────────────────
  Widget _buildExternalFallbackViewer() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.description, color: AppColors.primaryColor, size: 48),
            ),
            const SizedBox(height: 20),

            // File name
            Text(
              widget.url.split('/').last,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade800,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 24),

            // Status badge
            _buildDocStatusBadge(),
            const SizedBox(height: 16),

            // Instruction card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                _docReadConfirmed
                    ? 'You have confirmed that you have read this document. You may now check the confirmation box below.'
                    : 'Tap the button below to open the document in your device\'s viewer (e.g., Word, WPS Office). Read it completely, then return here to confirm.',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 28),

            // Open button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _openOfficeDoc,
                icon: const Icon(Icons.open_in_new, size: 18),
                label: Text(
                  _docHasBeenOpened ? 'Re-open Policy Document' : 'Open Policy Document',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _docReadConfirmed ? Colors.green.shade600 : AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
              ),
            ),

            // Manual "I've finished reading" button
            if (_docHasBeenOpened && !_docReadConfirmed) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _showDocReadConfirmationDialog,
                  icon: const Icon(Icons.check_circle_outline, size: 18),
                  label: const Text(
                    'I\'ve Finished Reading',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryColor,
                    side: BorderSide(color: AppColors.primaryColor),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDocStatusBadge() {
    if (_docReadConfirmed) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.green.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.green.shade600, size: 16),
            const SizedBox(width: 6),
            Text(
              'Document Read',
              style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      );
    }
    if (_docHasBeenOpened) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.orange.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.hourglass_top_rounded, color: Colors.orange.shade700, size: 16),
            const SizedBox(width: 6),
            Text(
              'Opened — Confirm when done',
              style: TextStyle(color: Colors.orange.shade800, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lock_outline_rounded, color: Colors.grey.shade600, size: 16),
          const SizedBox(width: 6),
          Text(
            'Not yet opened',
            style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // Shared error state UI
  // ──────────────────────────────────────────────
  Widget _buildErrorState({
    required IconData icon,
    required String title,
    required String message,
    required VoidCallback onRetry,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 48, color: Colors.red.shade400),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Try Again', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────
  // PDF viewer
  // ──────────────────────────────────────────────
  Widget _buildPdfViewer() {
    if (_pdfRenderFailed) {
      return _buildErrorState(
        icon: Icons.picture_as_pdf_outlined,
        title: 'Could Not Open PDF',
        message: 'The PDF file appears to be corrupted or in an unsupported format.',
        onRetry: _retryDownload,
      );
    }

    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              child: PDFView(
                filePath: _file!.path,
                enableSwipe: true,
                swipeHorizontal: false,
                autoSpacing: true,
                pageFling: true,
                pageSnap: true,
                defaultPage: _currentPage!,
                fitPolicy: FitPolicy.BOTH,
                preventLinkNavigation: false,
                onRender: (pages) {
                  setState(() {
                    _totalPages = pages;
                    _pdfLoading = true;
                  });
                },
                onError: (error) {
                  setState(() {
                    _pdfRenderFailed = true;
                  });
                },
                onPageError: (page, error) {
                  setState(() {
                    _pdfRenderFailed = true;
                  });
                },
                onViewCreated: (PDFViewController pdfViewController) {
                  _controller.complete(pdfViewController);
                },
                onLinkHandler: (String? uri) {},
                onPageChanged: (int? page, int? total) {
                  setState(() {
                    _currentPage = page;
                    _totalPages = total;
                  });
                },
              ),
            ),
            if (!_pdfLoading && !_pdfRenderFailed) const Center(child: CircularProgressIndicator()),
          ],
        ),
        // Page counter overlay
        if (_pdfLoading && _totalPages != null && _totalPages! > 0)
          Positioned(
            bottom: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Page ${(_currentPage ?? 0) + 1} / $_totalPages'
                '${_pdfFullyRead ? " ✓" : ""}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
