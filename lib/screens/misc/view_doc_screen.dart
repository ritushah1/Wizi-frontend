import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:open_file/open_file.dart';
import 'package:share_plus/share_plus.dart';
import '../../base/app_colors.dart';
import '../../base/common_methods.dart';
import '../../responsive_ui/responsive_ui.dart';

class ViewDocScreen extends StatefulWidget {
  final String? title;
  final String filePath;
  const ViewDocScreen({super.key, this.title = "View Attachment", required this.filePath});

  @override
  State<ViewDocScreen> createState() => _ViewDocScreenState();
}

class _ViewDocScreenState extends State<ViewDocScreen> {
  final Completer<PDFViewController> _controller = Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool _loading = false;
  String errorMessage = '';
  String fileType = 'unknown';
  File? fetchedFile;

  @override
  void initState() {
    super.initState();
    fetchFile();
  }

  Future<void> fetchFile() async {
    setState(() => _loading = true);
    fileType = getFileType(widget.filePath);

    try {
      if (fileType == 'pdf') {
        fetchedFile = await ShareFile.loadNetwork(widget.filePath);
      }
    } catch (e) {
      errorMessage = "Failed to load file: $e";
    } finally {
      setState(() => _loading = false);
    }
  }

  String getFileType(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(extension)) return 'image';
    if (['xls', 'xlsx', 'csv'].contains(extension)) return 'excel';
    if (extension == 'pdf') return 'pdf';
    return 'unknown';
  }

  Future<void> _handleDownload() async {
    setState(() => _loading = true);
    try {
      final file = fetchedFile ?? await ShareFile.loadNetwork(widget.filePath);
      fetchedFile = file;
      final result = await OpenFile.open(file.path);
      if (result.type != ResultType.done && result.message.isNotEmpty) {
        customToast(result.message);
      }
    } catch (e) {
      errorMessage = "Unable to open file: $e";
      customToast("Unable to open file.");
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _handleShare() async {
    setState(() => _loading = true);
    try {
      final file = fetchedFile ?? await ShareFile.loadNetwork(widget.filePath);
      fetchedFile = file;
      await Share.shareXFiles([XFile(file.path)]);
    } catch (e) {
      errorMessage = "Unable to share file.";
      customToast(errorMessage);
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text("${widget.title}", style: setAppBarStyle(context)),
            centerTitle: true,
            toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
            iconTheme: setIconThemeStyle(context),
            actions: <Widget>[
              setIconStyle(
                context,
                icon: Icons.download,
                onTap: _handleDownload,
              ),
              setIconStyle(
                context,
                icon: Icons.share,
                onTap: _handleShare,
              )
            ],
          ),
          body: _buildContent(),
          floatingActionButton: fileType != 'pdf'
              ? null
              : FutureBuilder<PDFViewController>(
                  future: _controller.future,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return FloatingActionButton.extended(
                        backgroundColor: AppColors.primaryColor,
                        label: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                          child: Text("Go to ${pages! ~/ 2}", style: setTitleStyle(context)),
                        ),
                        onPressed: () async {
                          await snapshot.data!.setPage(pages! ~/ 2);
                        },
                      );
                    }
                    return Container();
                  },
                ),
        ),

        /// Loading Overlay
        if (_loading) const Center(child: CircularProgressIndicator()),
      ],
    );
  }

  Widget _buildContent() {
    switch (fileType) {
      case 'pdf':
        return _buildPdfViewer();
      case 'image':
        return Center(
          child: Image.network(
            widget.filePath,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => _buildUnknownFileCard(),
          ),
        );
      default:
        return InkWell(
          onTap: _handleDownload,
          child: _buildUnknownFileCard(),
        );
    }
  }

  Widget _buildPdfViewer() {
    return _loading || fetchedFile == null
        ? const SizedBox()
        : errorMessage.isNotEmpty
            ? Center(child: Text(errorMessage))
            : Column(
                children: <Widget>[
                  Expanded(
                    child: PDFView(
                      filePath: fetchedFile?.path,
                      enableSwipe: true,
                      swipeHorizontal: true,
                      autoSpacing: false,
                      pageFling: true,
                      pageSnap: true,
                      defaultPage: currentPage ?? 0,
                      fitPolicy: FitPolicy.BOTH,
                      preventLinkNavigation: false,
                      onRender: (_pages) {
                        setState(() {
                          pages = _pages;
                        });
                      },
                      onError: (error) {
                        setState(() => errorMessage = error.toString());
                      },
                      onPageError: (page, error) {
                        setState(() => errorMessage = '$page: ${error.toString()}');
                      },
                      onViewCreated: (PDFViewController pdfViewController) {
                        _controller.complete(pdfViewController);
                      },
                      onPageChanged: (int? page, int? total) {
                        setState(() => currentPage = page);
                      },
                    ),
                  ),
                ],
              );
  }

  Widget _buildUnknownFileCard() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: Colors.blue,
          child: Icon(Icons.attach_file, size: 30, color: Colors.white),
        ),
        const SizedBox(height: 10),
        Text(
          widget.title ?? "Attachment",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
