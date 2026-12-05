import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../base/app_colors.dart';
import '../../../../responsive_ui/responsive_ui.dart';

class ViewImageScreen extends StatefulWidget {
  final File file;
  final String? title;
  final doc;
  ViewImageScreen({super.key, required this.file, required this.title, this.doc});

  @override
  State<ViewImageScreen> createState() => _ViewImageScreenState();
}

class _ViewImageScreenState extends State<ViewImageScreen> {
  final Completer<PDFViewController> _controller = Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool loding = false;
  String errorMessage = '';

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "${widget.title == null ? 'Document' : widget.title}",
          style: setAppBarStyle(context),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: <Widget>[
          setIconStyle(
            context,
            icon: Icons.share,
            onTap: () async {
              var file = await ShareFile.loadNetwork(
                "${AppColors.baseURL}uploads/employee-leave-attachment/${widget.doc}",
              );
              await Share.shareXFiles([XFile(file.path)]);
            },
          )
        ],
      ),
      body: Stack(
        children: [
          widget.doc.split('.')[1] == 'pdf'
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: PDFView(
                  filePath: widget.file.path,
                  enableSwipe: true,
                  swipeHorizontal: true,
                  autoSpacing: false,
                  pageFling: true,
                  pageSnap: true,
                  defaultPage: currentPage!,
                  fitPolicy: FitPolicy.BOTH,
                  preventLinkNavigation: false,
                  onRender: (_pages) {
                    setState(() {
                      pages = _pages;
                      loding = true;
                    });
                  },
                  onError: (error) {
                    setState(() {
                      errorMessage = error.toString();
                    });
                  },
                  onPageError: (page, error) {
                    setState(() {
                      errorMessage = '$page: ${error.toString()}';
                    });
                  },
                  onViewCreated: (PDFViewController pdfViewController) {
                    _controller.complete(pdfViewController);
                  },
                  onLinkHandler: (String? uri) {},
                  onPageChanged: (int? page, int? total) {
                    setState(() {
                      currentPage = page;
                    });
                  },
                ),
              ),
              errorMessage.isEmpty
                  ? !loding
                  ? const Center(
                child: CircularProgressIndicator(),
              )
                  : Container()
                  : Center(
                child: Text(errorMessage),
              ),
            ],
          )
              : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Flexible(
                  child: Image.network(
                    "${AppColors.baseURL}uploads/employee-leave-attachment/${widget.doc}",
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}