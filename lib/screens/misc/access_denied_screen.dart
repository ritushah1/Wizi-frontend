// import 'package:flutter/material.dart';
// import 'package:hrms/screens/home_screen.dart';
// import '../../base/app_colors.dart';
// import '../../responsive_ui/responsive_ui.dart';
//
// /// Screen shown when the user attempts to access a resource they don't have
// /// permission to view (HTTP 403 Forbidden).
// class AccessDeniedScreen extends StatelessWidget {
//   final String message;
//
//   const AccessDeniedScreen({
//     Key? key,
//     this.message = 'You do not have permission to access this resource.',
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final Size size = MediaQuery.of(context).size;
//     final bool isTablet = size.width >= 600;
//     double height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: Colors.grey.shade50, // Soft background color
//       appBar: AppBar(
//         title: Text(
//           "Access Denied",
//           style: setAppBarStyle(context),
//         ),
//         centerTitle: true,
//         toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
//         iconTheme: setIconThemeStyle(context),
//       ),
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             physics: const BouncingScrollPhysics(),
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: isTablet ? size.width * 0.15 : 24.0,
//                 vertical: 16.0,
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   // --- Modern Visual Graphic ---
//                   _buildVisualIllustration(size, isTablet),
//                   const SizedBox(height: 32),
//                   // --- Description Message ---
//                   Text(
//                     message,
//                     style: TextStyle(
//                       fontSize: isTablet ? 18 : 15,
//                       color: Colors.grey.shade600,
//                       height: 1.5,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 40),
//
//                   // --- Interactive Buttons ---
//                   _buildActionButtons(context, size, isTablet),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Builds a beautiful, modern lock graphic with soft glowing background rings
//   Widget _buildVisualIllustration(Size size, bool isTablet) {
//     double iconBgSize = isTablet ? 140 : 100;
//
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         // Outer glowing ring
//         Container(
//           width: iconBgSize * 1.4,
//           height: iconBgSize * 1.4,
//           decoration: BoxDecoration(
//             color: AppColors.primaryColor.withOpacity(0.05),
//             shape: BoxShape.circle,
//           ),
//         ),
//         // Inner glowing ring
//         Container(
//           width: iconBgSize * 1.1,
//           height: iconBgSize * 1.1,
//           decoration: BoxDecoration(
//             color: AppColors.primaryColor.withOpacity(0.08),
//             shape: BoxShape.circle,
//           ),
//         ),
//         // Central Icon Container
//         Container(
//           width: iconBgSize,
//           height: iconBgSize,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             shape: BoxShape.circle,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.06),
//                 blurRadius: 16,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: Icon(
//             Icons.lock_person_outlined, // Friendlier than a basic red lock
//             size: iconBgSize * 0.45,
//             color: AppColors.primaryColor,
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// Builds responsive primary and secondary buttons
//   Widget _buildActionButtons(BuildContext context, Size size, bool isTablet) {
//     final double buttonWidth = isTablet ? 320 : double.infinity;
//
//     return Container(
//       constraints: BoxConstraints(maxWidth: buttonWidth),
//       child: Column(
//         children: [
//           // Primary Button: Go Back safely
//           SizedBox(
//             width: double.infinity,
//             height: 52,
//             child: ElevatedButton(
//               onPressed: () => Navigator.of(context).pop(),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.primaryColor,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Icons.arrow_back_rounded, size: 20),
//                   const SizedBox(width: 8),
//                   Text(
//                     "Go Back",
//                     style: TextStyle(
//                       fontSize: isTablet ? 18 : 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 12),
//
//           // Secondary Button: Escape hatch to dashboard/home
//           SizedBox(
//             width: double.infinity,
//             height: 52,
//             child: OutlinedButton(
//               onPressed: () {
//                 Navigator.pushAndRemoveUntil(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const HomeScreen(navIndex: 0),
//                     ),
//                     (route) => false);
//               },
//               style: OutlinedButton.styleFrom(
//                 side: BorderSide(color: Colors.grey.shade300, width: 1.5),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//               child: Text(
//                 "Go to Home",
//                 style: TextStyle(
//                   fontSize: isTablet ? 18 : 16,
//                   color: Colors.grey.shade700,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
