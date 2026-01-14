
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ApiImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;

  const ApiImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return _buildPlaceholder();
    }

    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (_, __, ___) => _buildPlaceholder(),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      child: const Icon(Icons.image, color: Colors.grey),
    );
  }
}

/// ======================
/// IMAGE + PDF VIEWER
/// ======================
class ApiMediaViewer extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const ApiMediaViewer({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  bool get isPdf => url.toLowerCase().endsWith('.pdf');

  bool get isImage =>
      url.toLowerCase().endsWith('.png') ||
          url.toLowerCase().endsWith('.jpg') ||
          url.toLowerCase().endsWith('.jpeg') ||
          url.toLowerCase().endsWith('.webp');

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return _placeholder();
    }

    if (isPdf) {
      return _pdfPreview();
    }

    if (isImage) {
      return Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }

    return _unsupported();
  }

  Widget _pdfPreview() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.picture_as_pdf, size: 48, color: Colors.red),
          const SizedBox(height: 8),
          const Text(
            "Layout PDF",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: _openPdf,
            icon: const Icon(Icons.open_in_new),
            label: const Text("Open PDF"),
          ),
        ],
      ),
    );
  }

  Future<void> _openPdf() async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade300,
      child: const Icon(Icons.image_not_supported, size: 40),
    );
  }

  Widget _unsupported() {
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      child: const Text("Unsupported file format"),
    );
  }
}





// import 'package:flutter/material.dart';
//
// class ApiImage extends StatelessWidget {
//   final String imageUrl;
//   final double? width;
//   final double? height;
//   final BoxFit fit;
//
//   const ApiImage({
//     super.key,
//     required this.imageUrl,
//     this.width,
//     this.height,
//     this.fit = BoxFit.cover,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     if (imageUrl.isEmpty) {
//       return _buildPlaceholder();
//     }
//
//     return Image.network(
//       imageUrl,
//       width: width,
//       height: height,
//       fit: fit,
//       loadingBuilder: (context, child, loadingProgress) {
//         if (loadingProgress == null) return child;
//         return const Center(child: CircularProgressIndicator());
//       },
//       errorBuilder: (context, error, stackTrace) {
//         return _buildPlaceholder();
//       },
//     );
//   }
//
//   Widget _buildPlaceholder() {
//     return Container(
//       color: Colors.grey[300],
//       width: width,
//       height: height,
//       child: const Icon(Icons.image, color: Colors.grey),
//     );
//   }
// }





