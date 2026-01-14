import 'package:flutter/material.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import '../../features/auth/model/exhibition_model.dart';
import '../../features/auth/presentation/all_companies_screen.dart';
import '../theme/app_colors.dart';

class ExhibitionSideMenu extends StatelessWidget {
  final Exhibition exhibition;

  const ExhibitionSideMenu({super.key, required this.exhibition});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          _header(),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _section("Exhibition"),
                _item(context, Icons.info, "About Organiser",
                    exhibition.addedBy),
                _item(context, Icons.location_on, "Venue",
                    "${exhibition.venue}\n${exhibition.exhibitionAddress}"),
                _imageItem(context, Icons.map, "Layout / Floor Plan",
                    exhibition.layoutUrl),

                _divider(),

                _section("Exhibitors"),
                _navigateItem(
                  context,
                  Icons.business,
                  "Exhibitor List",
                      () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AllCompaniesScreen(
                          exhibitionId: exhibition.id,
                        )  ,
                      ),
                    );
                  },
                ),

                _divider(),

                _section("Event Info"),
                _item(context, Icons.category, "Product Category", exhibition.category),
                _item(context, Icons.mic, "Speakers", exhibition.speakers),
                _item(context, Icons.schedule, "Sessions", exhibition.session),
                _item(context, Icons.handshake, "Sponsor", exhibition.sponsor),
                _item(context, Icons.group, "Partners", exhibition.partners),

                _divider(),

                _section("Legal"),
                _item(context, Icons.privacy_tip, "Privacy Policy",
                    exhibition.privacyPolicy),
                _item(context, Icons.description, "Terms of Services",
                    exhibition.termsOfService),
                _item(context, Icons.support_agent, "Support",
                    exhibition.support),

                _divider(),

                _item(
                  context,
                  Icons.apps,
                  "About App",
                  "This app helps users explore exhibitions and exhibitors easily.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= UI PARTS =================

  Widget _header() {
    return Container(
      height: 200,
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
        ),
      ),
      alignment: Alignment.bottomLeft,
      child: Text(
        exhibition.exhibitionName,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.textLight,
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 24);

  Widget _item(
      BuildContext context, IconData icon, String title, String? value) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                SideMenuDetailScreen(title: title, content: value ?? "N/A"),
          ),
        );
      },
    );
  }

  Widget _imageItem(
      BuildContext context, IconData icon, String title, String? imageUrl) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                SideMenuDetailScreen(title: title, imageUrl: imageUrl),
          ),
        );
      },
    );
  }

  Widget _navigateItem(BuildContext context, IconData icon, String title,
      VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.secondary),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}

class SideMenuDetailScreen extends StatefulWidget {
  final String title;
  final String? content;
  final String? imageUrl;

  const SideMenuDetailScreen({
    super.key,
    required this.title,
    this.content,
    this.imageUrl,
  });

  @override
  State<SideMenuDetailScreen> createState() => _SideMenuDetailScreenState();
}

class _SideMenuDetailScreenState extends State<SideMenuDetailScreen> {
  final TransformationController _controller = TransformationController();

  bool get isLayout =>
      widget.title.toLowerCase().contains("layout") ||
          widget.title.toLowerCase().contains("floor");

  void _zoom(double scale) {
    final matrix = _controller.value.clone();
    matrix.scale(scale);
    _controller.value = matrix;
  }

  void _zoomIn() => _zoom(1.2);
  void _zoomOut() => _zoom(0.8);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: AppColors.primary,
      ),
      body: widget.imageUrl != null && isLayout
          ? _halfScreenLayout()
          : _textView(),
    );
  }

  // ================= HALF SCREEN FLOOR PLAN =================

  Widget _halfScreenLayout() {
    return Column(
      children: [
        // ---------- IMAGE AREA (HALF SCREEN) ----------
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.45,
          child: Stack(
            children: [
              InteractiveViewer(
                transformationController: _controller,
                minScale: 1,
                maxScale: 5,
                panEnabled: true,
                scaleEnabled: true,
                child: Center(
                  child: ApiImage(
                    imageUrl: widget.imageUrl!,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // ---------- ZOOM CONTROLS ----------
              Positioned(
                right: 12,
                bottom: 12,
                child: Column(
                  children: [
                    _zoomButton(Icons.add, _zoomIn),
                    const SizedBox(height: 8),
                    _zoomButton(Icons.remove, _zoomOut),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ---------- BOTTOM INFO ----------
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text(
                      "Layout Instructions",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  "• Pinch to zoom\n"
                      "• Drag to move the layout\n"
                      "• Use + / − buttons for precise zooming\n"
                      "• Refer stall numbers for easy navigation",
                  style: TextStyle(fontSize: 14, height: 1.6),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ================= TEXT VIEW =================

  Widget _textView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            widget.content ?? "No data available",
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  // ================= ZOOM BUTTON =================

  Widget _zoomButton(IconData icon, VoidCallback onTap) {
    return Material(
      elevation: 4,
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: AppColors.primary),
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
//
// class ExhibitionSideMenu extends StatelessWidget {
//   final String layoutUrl;
//
//   const ExhibitionSideMenu({
//     super.key,
//     required this.layoutUrl, required Exhibition exhibition,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: const BoxDecoration(color: Colors.blueAccent),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 CircleAvatar(radius: 30, backgroundColor: Colors.white),
//                 SizedBox(height: 12),
//                 Text(
//                   "Exhibition Menu",
//                   style: TextStyle(color: Colors.white, fontSize: 18),
//                 ),
//               ],
//             ),
//           ),
//
//           _tile(context, "About Organiser", Icons.info, route: "/about-organiser"),
//           _tile(context, "Venue", Icons.location_city, route: "/venue"),
//
//           /// ✅ Layout / Floor Plan (custom navigation with extra)
//           _tile(
//             context,
//             "Layout / Floor Plan",
//             Icons.map,
//             onTap: () {
//               Navigator.pop(context); // close drawer
//               context.push(
//                 '/layout',
//                 extra: layoutUrl,
//               );
//             },
//           ),
//
//           _tile(context, "Exhibitor List", Icons.list, route: "/exhibitors"),
//           _tile(context, "Product Category", Icons.category, route: "/categories"),
//           _tile(context, "Speakers", Icons.person_pin, route: "/speakers"),
//           _tile(context, "Sessions", Icons.schedule, route: "/sessions"),
//           _tile(context, "Show Interest", Icons.favorite, route: "/interest"),
//           _tile(context, "Sponsor", Icons.verified, route: "/sponsor"),
//           _tile(context, "Privacy Policy", Icons.privacy_tip, route: "/privacy"),
//           _tile(context, "Partners", Icons.handshake, route: "/partners"),
//           _tile(context, "Terms of Services", Icons.description, route: "/terms"),
//           _tile(context, "Support", Icons.support_agent, route: "/support"),
//           _tile(context, "About App", Icons.apps, route: "/about-app"),
//         ],
//       ),
//     );
//   }
//
//   /// ✅ Reusable tile (supports route OR custom onTap)
//   Widget _tile(
//       BuildContext context,
//       String title,
//       IconData icon, {
//         String? route,
//         VoidCallback? onTap,
//       }) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.blueAccent),
//       title: Text(title),
//       onTap: onTap ??
//               () {
//             Navigator.pop(context);
//             if (route != null) {
//               context.push(route);
//             }
//           },
//     );
//   }
// }
