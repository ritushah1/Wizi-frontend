import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/models/misc/acceptance_document_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/misc/acceptance_view_document_screen.dart';

class DocumentAcceptanceScreen extends StatefulWidget {
  final List<Data> documents;
  final VoidCallback? onAllAccepted;

  const DocumentAcceptanceScreen({
    super.key,
    required this.documents,
    this.onAllAccepted,
  });

  @override
  State<DocumentAcceptanceScreen> createState() => _DocumentAcceptanceScreenState();
}

class _DocumentAcceptanceScreenState extends State<DocumentAcceptanceScreen> {
  final Map<String, bool> _acceptedDocuments = {};

  @override
  void initState() {
    super.initState();
    // Initialize all documents as not accepted
    for (var doc in widget.documents) {
      _acceptedDocuments[doc.id!] = false;
    }
  }

  bool get _allAccepted => _acceptedDocuments.values.every((accepted) => accepted);

  Future<void> _viewDocument(Data document) async {
    if (document.document == null || document.document!.isEmpty) {
      customToast('Document not available');
      return;
    }

    final String documentUrl = '${AppColors.baseURL}${document.document}';

    final accepted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => AcceptanceViewDocumentScreen(
          url: documentUrl,
          doc: document.document!,
          title: document.name ?? 'Document',
          documentId: document.id!,
          isAlreadyAccepted: _acceptedDocuments[document.id!] ?? false,
        ),
      ),
    );

    if (accepted == true) {
      if (mounted) {
        setState(() {
          _acceptedDocuments[document.id!] = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        // Prevent back navigation if not all documents are accepted
        if (!_allAccepted) {
          _showExitWarning();
          return false;
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Policy Documents',
            style: setAppBarStyle(context),
          ),
          leadingWidth: width * 0.10,
          centerTitle: true,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
          automaticallyImplyLeading: _allAccepted,
        ),
        body: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.1),
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade200),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.description_outlined,
                        color: AppColors.primaryColor,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Required Policy Documents',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please review and mark all policy documents below as read to continue using the app.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildProgressIndicator(),
                ],
              ),
            ),

            // Documents List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: widget.documents.length,
                itemBuilder: (context, index) {
                  return _buildDocumentCard(widget.documents[index]);
                },
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _allAccepted
                    ? () {
                        Navigator.pop(context, true); // Close screen with success
                        widget.onAllAccepted?.call();
                      }
                    : null, // Disabled when not all documents are accepted
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  disabledBackgroundColor: Colors.grey.shade300,
                  foregroundColor: Colors.white,
                  disabledForegroundColor: Colors.grey.shade500,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _allAccepted ? 'Continue' : 'Read All Policy Documents to Continue',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    final acceptedCount = _acceptedDocuments.values.where((v) => v).length;
    final totalCount = widget.documents.length;
    final progress = acceptedCount / totalCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progress',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            Text(
              '$acceptedCount of $totalCount read',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(
              progress == 1.0 ? Colors.green.shade600 : AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDocumentCard(Data document) {
    final isAccepted = _acceptedDocuments[document.id] ?? false;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isAccepted ? Colors.green.shade300 : Colors.grey.shade200,
          width: isAccepted ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Document Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isAccepted ? Colors.green.shade50 : AppColors.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    isAccepted ? Icons.check_circle : Icons.description,
                    color: isAccepted ? Colors.green.shade600 : AppColors.primaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        document.name ?? 'Policy Document',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      if (isAccepted)
                        Text(
                          'Read',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.green.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            // Document Description
            if (document.description != null && document.description!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                document.description!,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
            ],

            const SizedBox(height: 16),

            // View & Accept Document Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _viewDocument(document),
                icon: Icon(
                  isAccepted ? Icons.check_circle_outline : Icons.visibility,
                  size: 18,
                ),
                label: const Text(
                  'View Document',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isAccepted ? Colors.green.shade600 : AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showExitWarning() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange.shade600, size: 28),
            const SizedBox(width: 12),
            const Text('Documents Required'),
          ],
        ),
        content: const Text(
          'You must read all required documents before you can continue using the app.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
