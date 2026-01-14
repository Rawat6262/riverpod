import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:url_launcher/url_launcher.dart';

class LayoutFloorPlanScreen extends StatelessWidget {
  final String layoutUrl;

  const LayoutFloorPlanScreen({
    super.key,
    required this.layoutUrl,
  });

  bool get isPdf => layoutUrl.toLowerCase().contains('.pdf');

  bool get isImage =>
      layoutUrl.toLowerCase().contains('.png') ||
          layoutUrl.toLowerCase().contains('.jpg') ||
          layoutUrl.toLowerCase().contains('.jpeg') ||
          layoutUrl.toLowerCase().contains('.webp');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Layout / Floor Plan")),
      body: _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (layoutUrl.isEmpty) {
      return const Center(child: Text("Layout not available"));
    }

    /// ✅ IMAGE VIEWER (FULL MAP-LIKE EXPERIENCE)
    if (isImage) {
      return PhotoView(
        imageProvider: NetworkImage(layoutUrl),
        minScale: PhotoViewComputedScale.contained,
        maxScale: PhotoViewComputedScale.covered * 4,
        backgroundDecoration: const BoxDecoration(color: Colors.black),
      );
    }

    /// ⚠️ PDF – BACKEND ISSUE (OPEN EXTERNALLY)
    if (isPdf) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.picture_as_pdf, size: 80, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              "PDF layout detected",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "This PDF cannot be previewed inside the app due to server configuration.",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.open_in_new),
              label: const Text("Open PDF"),
              onPressed: () async {
                final uri = Uri.parse(layoutUrl);
                await launchUrl(
                  uri,
                  mode: LaunchMode.externalApplication,
                );
              },
            ),
          ],
        ),
      );
    }
    return const Center(child: Text("Unsupported format"));
  }
}



// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:http/http.dart' as http;
// import 'package:path_provider/path_provider.dart';
// import 'package:photo_view/photo_view.dart';
//
// class LayoutFloorPlanScreen extends StatefulWidget {
//   final String layoutUrl;
//
//   const LayoutFloorPlanScreen({
//     super.key,
//     required this.layoutUrl,
//   });
//
//   @override
//   State<LayoutFloorPlanScreen> createState() =>
//       _LayoutFloorPlanScreenState();
// }
//
// class _LayoutFloorPlanScreenState extends State<LayoutFloorPlanScreen> {
//   File? pdfFile;
//   bool loading = false;
//
//   bool get isPdf => widget.layoutUrl.toLowerCase().endsWith('.pdf');
//   bool get isImage =>
//       widget.layoutUrl.toLowerCase().endsWith('.png') ||
//           widget.layoutUrl.toLowerCase().endsWith('.jpg') ||
//           widget.layoutUrl.toLowerCase().endsWith('.jpeg') ||
//           widget.layoutUrl.toLowerCase().endsWith('.webp');
//
//   @override
//   void initState() {
//     super.initState();
//     if (isPdf) {
//       _downloadPdf();
//     }
//   }
//
//   Future<void> _downloadPdf() async {
//     setState(() => loading = true);
//
//     final response = await http.get(Uri.parse(widget.layoutUrl));
//     final dir = await getTemporaryDirectory();
//     final file = File('${dir.path}/layout.pdf');
//
//     await file.writeAsBytes(response.bodyBytes);
//
//     setState(() {
//       pdfFile = file;
//       loading = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Layout / Floor Plan")),
//       body: _buildViewer(),
//     );
//   }
//
//   Widget _buildViewer() {
//     if (widget.layoutUrl.isEmpty) {
//       return const Center(child: Text("Layout not available"));
//     }
//
//     if (isPdf) {
//       if (loading) {
//         return const Center(child: CircularProgressIndicator());
//       }
//
//       if (pdfFile == null) {
//         return const Center(child: Text("Failed to load PDF"));
//       }
//
//       return PDFView(
//         filePath: pdfFile!.path,
//         enableSwipe: true,
//         swipeHorizontal: true,
//         autoSpacing: true,
//         pageFling: true,
//       );
//     }
//
//     if (isImage) {
//       return PhotoView(
//         imageProvider: NetworkImage(widget.layoutUrl),
//         minScale: PhotoViewComputedScale.contained,
//         maxScale: PhotoViewComputedScale.covered * 4,
//         backgroundDecoration:
//         const BoxDecoration(color: Colors.black),
//       );
//     }
//     return const Center(child: Text("Unsupported layout format"));
//   }
// }
