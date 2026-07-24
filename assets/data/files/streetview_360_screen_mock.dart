// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'dart:ui';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:first_app/office/sevenWonder/responsive_ui.dart';
// import 'package:first_app/office/sevenWonder/model.dart';
//
// /// Mock implementation for development/testing without Google Street View API
// /// Use this if you don't have API keys set up yet
//
// class StreetView360Controller extends GetxController {
//   var isLoading = true.obs;
//   var hasError = false.obs;
//   var errorMessage = ''.obs;
//   var currentZoom = 0.0.obs;
//   var currentBearing = 0.0.obs;
//   var currentTilt = 0.0.obs;
//   var panoramaReady = false.obs;
//
//   Future<void> initPanorama(double latitude, double longitude) async {
//     try {
//       isLoading.value = true;
//       hasError.value = false;
//       // Simulate loading delay
//       await Future.delayed(const Duration(milliseconds: 1200));
//       isLoading.value = false;
//       panoramaReady.value = true;
//     } catch (e) {
//       hasError.value = true;
//       errorMessage.value = 'Unable to load Street View: ${e.toString()}';
//       isLoading.value = false;
//     }
//   }
//
//   void resetView() {
//     currentZoom.value = 0.0;
//     currentTilt.value = 0.0;
//     currentBearing.value = 0.0;
//   }
//
//   void zoomIn() {
//     if (currentZoom.value < 2.0) {
//       currentZoom.value += 0.5;
//     }
//   }
//
//   void zoomOut() {
//     if (currentZoom.value > -2.0) {
//       currentZoom.value -= 0.5;
//     }
//   }
//
//   void updateBearing(double newBearing) {
//     currentBearing.value = newBearing % 360;
//   }
//
//   void updateTilt(double newTilt) {
//     currentTilt.value = newTilt.clamp(-85, 85);
//   }
//
//   Future<void> openInMaps(double latitude, double longitude) async {
//     final Uri mapsUrl = Uri.parse(
//       'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
//     );
//     if (await canLaunchUrl(mapsUrl)) {
//       await launchUrl(mapsUrl);
//     }
//   }
//
//   Future<void> requestLocationPermission() async {
//     final status = await Permission.location.request();
//     if (status.isGranted) {
//       getCurrentLocation();
//     } else {
//       Get.snackbar(
//         'Permission Denied',
//         'Location permission is required',
//         backgroundColor: const Color(0xFF1C2541),
//         colorText: Colors.white,
//       );
//     }
//   }
//
//   Future<void> getCurrentLocation() async {
//     try {
//       final position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.best,
//       );
//       Get.snackbar(
//         'Location',
//         'Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}',
//         backgroundColor: const Color(0xFF1C2541),
//         colorText: Colors.white,
//         duration: const Duration(seconds: 2),
//       );
//     } catch (e) {
//       Get.snackbar(
//         'Location Error',
//         'Could not get current location',
//         backgroundColor: const Color(0xFF1C2541),
//         colorText: Colors.white,
//       );
//     }
//   }
// }
//
// class StreetView360Screen extends StatefulWidget {
//   final SevenWonder wonder;
//
//   const StreetView360Screen({super.key, required this.wonder});
//
//   @override
//   State<StreetView360Screen> createState() => _StreetView360ScreenState();
// }
//
// class _StreetView360ScreenState extends State<StreetView360Screen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late StreetView360Controller controller;
//   late Offset _lastDrag;
//   late Offset _dragStart;
//
//   @override
//   void initState() {
//     super.initState();
//     controller = Get.put(StreetView360Controller());
//
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );
//
//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );
//
//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.1),
//       end: Offset.zero,
//     ).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
//     );
//
//     _animationController.forward();
//     _lastDrag = Offset.zero;
//     _dragStart = Offset.zero;
//     controller.initPanorama(widget.wonder.latitude, widget.wonder.longitude);
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     ResponsiveHelper.init(context);
//
//     const backgroundColor = Color(0xFF0B132B);
//     const cardColor = Color(0xFF1C2541);
//     const accentCyan = Color(0xFF00B4D8);
//
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: Padding(
//           padding: EdgeInsets.all(ResponsiveHelper.wp(2)),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(50),
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
//               child: Material(
//                 color: Colors.white.withOpacity(0.08),
//                 child: InkWell(
//                   onTap: () => Get.back(),
//                   borderRadius: BorderRadius.circular(50),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.15),
//                         width: 1,
//                       ),
//                     ),
//                     child: Icon(
//                       Icons.arrow_back_ios_new_rounded,
//                       color: Colors.white,
//                       size: ResponsiveHelper.responsiveText(18),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         title: Text(
//           widget.wonder.name,
//           style: TextStyle(
//             fontFamily: 'Poppins',
//             fontSize: ResponsiveHelper.responsiveText(16),
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Colors.black.withOpacity(0.3),
//                 Colors.transparent,
//               ],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//             ),
//           ),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CircularProgressIndicator(
//                   color: accentCyan,
//                   strokeWidth: 3,
//                 ),
//                 SizedBox(height: ResponsiveHelper.hp(2)),
//                 Text(
//                   'Loading Street View...',
//                   style: TextStyle(
//                     fontFamily: 'Poppins',
//                     fontSize: ResponsiveHelper.responsiveText(14),
//                     color: Colors.white70,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }
//
//         if (controller.hasError.value) {
//           return _buildErrorState(accentCyan, cardColor);
//         }
//
//         return Stack(
//           fit: StackFit.expand,
//           children: [
//             // --- MOCK PANORAMA VIEW ---
//             Container(
//               color: backgroundColor,
//               child: GestureDetector(
//                 onPanStart: (details) {
//                   _dragStart = details.globalPosition;
//                 },
//                 onPanUpdate: (details) {
//                   final delta = details.globalPosition - _dragStart;
//                   // Horizontal drag = bearing
//                   controller.updateBearing(
//                     controller.currentBearing.value + (delta.dx / 2),
//                   );
//                   // Vertical drag = tilt
//                   controller.updateTilt(
//                     controller.currentTilt.value - (delta.dy / 2),
//                   );
//                   _dragStart = details.globalPosition;
//                 },
//                 onLongPress: () {
//                   Get.snackbar(
//                     'Hint',
//                     'Drag to rotate panorama, pinch to zoom',
//                     backgroundColor: cardColor,
//                     colorText: Colors.white,
//                     duration: const Duration(seconds: 2),
//                   );
//                 },
//                 child: Stack(
//                   fit: StackFit.expand,
//                   children: [
//                     // Background image with zoom effect
//                     Obx(() {
//                       return Transform.scale(
//                         scale: 1.0 + (controller.currentZoom.value * 0.1),
//                         child: Image.asset(
//                           'assets/sevenWonder/${widget.wonder.image}',
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) {
//                             return Container(
//                               color: cardColor,
//                               child: Center(
//                                 child: Icon(
//                                   Icons.image_not_supported,
//                                   color: Colors.grey,
//                                   size:
//                                       ResponsiveHelper.responsiveText(64),
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       );
//                     }),
//
//                     // Overlay with bearing/tilt info
//                     Positioned.fill(
//                       child: Obx(() {
//                         return Container(
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topCenter,
//                               end: Alignment.bottomCenter,
//                               colors: [
//                                 Colors.black.withOpacity(0.2),
//                                 Colors.transparent,
//                                 Colors.black.withOpacity(0.3),
//                               ],
//                             ),
//                           ),
//                           child: Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   Icons.explore_rounded,
//                                   color: accentCyan.withOpacity(0.5),
//                                   size: ResponsiveHelper.responsiveText(80),
//                                 ),
//                                 SizedBox(
//                                   height: ResponsiveHelper.hp(2),
//                                 ),
//                                 Text(
//                                   '360° Panorama View',
//                                   style: TextStyle(
//                                     fontFamily: 'Poppins',
//                                     fontSize:
//                                         ResponsiveHelper.responsiveText(20),
//                                     fontWeight: FontWeight.bold,
//                                     color: accentCyan,
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   height: ResponsiveHelper.hp(1.5),
//                                 ),
//                                 Text(
//                                   'Drag to rotate • Pinch to zoom',
//                                   style: TextStyle(
//                                     fontFamily: 'Poppins',
//                                     fontSize:
//                                         ResponsiveHelper.responsiveText(12),
//                                     color: Colors.white60,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//
//                     // Bearing indicator
//                     Positioned(
//                       top: ResponsiveHelper.hp(12),
//                       left: 0,
//                       right: 0,
//                       child: Obx(() {
//                         return Center(
//                           child: Column(
//                             children: [
//                               Icon(
//                                 Icons.north_rounded,
//                                 color: accentCyan.withOpacity(0.6),
//                                 size: ResponsiveHelper.responsiveText(24),
//                               ),
//                               SizedBox(
//                                 height: ResponsiveHelper.hp(0.5),
//                               ),
//                               Text(
//                                 'Bearing: ${controller.currentBearing.value.toStringAsFixed(1)}°',
//                                 style: TextStyle(
//                                   fontFamily: 'Poppins',
//                                   fontSize:
//                                       ResponsiveHelper.responsiveText(11),
//                                   color: accentCyan.withOpacity(0.7),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       }),
//                     ),
//
//                     // Zoom level indicator
//                     Positioned(
//                       bottom: ResponsiveHelper.hp(20),
//                       right: ResponsiveHelper.wp(3),
//                       child: Obx(() {
//                         return ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: BackdropFilter(
//                             filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//                             child: Container(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: ResponsiveHelper.wp(3),
//                                 vertical: ResponsiveHelper.hp(0.8),
//                               ),
//                               decoration: BoxDecoration(
//                                 color: cardColor.withOpacity(0.5),
//                                 borderRadius: BorderRadius.circular(8),
//                                 border: Border.all(
//                                   color: accentCyan.withOpacity(0.3),
//                                   width: 1,
//                                 ),
//                               ),
//                               child: Text(
//                                 'Zoom: ${controller.currentZoom.value.toStringAsFixed(1)}x',
//                                 style: TextStyle(
//                                   fontFamily: 'Poppins',
//                                   fontSize:
//                                       ResponsiveHelper.responsiveText(10),
//                                   color: accentCyan,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             // --- FLOATING BOTTOM CARD ---
//             SlideTransition(
//               position: _slideAnimation,
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: Positioned(
//                   bottom: ResponsiveHelper.hp(2),
//                   left: ResponsiveHelper.wp(4),
//                   right: ResponsiveHelper.wp(4),
//                   child: ClipRRect(
//                     borderRadius:
//                         BorderRadius.circular(ResponsiveHelper.hp(2.5)),
//                     child: BackdropFilter(
//                       filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
//                       child: Container(
//                         padding: EdgeInsets.all(ResponsiveHelper.wp(4)),
//                         decoration: BoxDecoration(
//                           color: cardColor.withOpacity(0.55),
//                           borderRadius: BorderRadius.circular(
//                             ResponsiveHelper.hp(2.5),
//                           ),
//                           border: Border.all(
//                             color: Colors.white.withOpacity(0.12),
//                             width: 1.5,
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.3),
//                               blurRadius: 20,
//                               offset: const Offset(0, 8),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             ClipRRect(
//                               borderRadius: BorderRadius.circular(
//                                 ResponsiveHelper.hp(1.5),
//                               ),
//                               child: Container(
//                                 height: ResponsiveHelper.hp(12),
//                                 width: double.infinity,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: Colors.white.withOpacity(0.1),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: Image.asset(
//                                   'assets/sevenWonder/${widget.wonder.image}',
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (context, error, stackTrace) {
//                                     return Container(
//                                       color: Colors.grey[800],
//                                       child: const Icon(
//                                         Icons.image_not_supported,
//                                         color: Colors.grey,
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: ResponsiveHelper.hp(1.2)),
//                             Text(
//                               widget.wonder.name,
//                               style: TextStyle(
//                                 fontFamily: 'Poppins',
//                                 fontSize: ResponsiveHelper.responsiveText(16),
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             SizedBox(height: ResponsiveHelper.hp(0.6)),
//                             Text(
//                               widget.wonder.description,
//                               style: TextStyle(
//                                 fontFamily: 'Poppins',
//                                 fontSize: ResponsiveHelper.responsiveText(11),
//                                 color: Colors.white70,
//                                 height: 1.4,
//                               ),
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             SizedBox(height: ResponsiveHelper.hp(1.2)),
//                             Row(
//                               children: [
//                                 Icon(
//                                   Icons.location_on_rounded,
//                                   color: const Color(0xFF00B4D8),
//                                   size: ResponsiveHelper.responsiveText(14),
//                                 ),
//                                 SizedBox(width: ResponsiveHelper.wp(1.5)),
//                                 Expanded(
//                                   child: Text(
//                                     '${widget.wonder.latitude.toStringAsFixed(4)}, ${widget.wonder.longitude.toStringAsFixed(4)}',
//                                     style: TextStyle(
//                                       fontFamily: 'Poppins',
//                                       fontSize:
//                                           ResponsiveHelper.responsiveText(10),
//                                       color: const Color(0xFF00B4D8),
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//
//             // --- FLOATING CONTROL BUTTONS ---
//             Positioned(
//               top: ResponsiveHelper.hp(10),
//               right: ResponsiveHelper.wp(3),
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: Column(
//                   children: [
//                     _buildFloatingButton(
//                       icon: Icons.explore_rounded,
//                       tooltip: 'Compass',
//                       onTap: () => controller.resetView(),
//                       accentCyan: const Color(0xFF00B4D8),
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//                     _buildFloatingButton(
//                       icon: Icons.center_focus_strong_rounded,
//                       tooltip: 'Reset View',
//                       onTap: () => controller.resetView(),
//                       accentCyan: const Color(0xFF00B4D8),
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//                     _buildFloatingButton(
//                       icon: Icons.zoom_in_rounded,
//                       tooltip: 'Zoom In',
//                       onTap: () => controller.zoomIn(),
//                       accentCyan: const Color(0xFF00B4D8),
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//                     _buildFloatingButton(
//                       icon: Icons.zoom_out_rounded,
//                       tooltip: 'Zoom Out',
//                       onTap: () => controller.zoomOut(),
//                       accentCyan: const Color(0xFF00B4D8),
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//                     _buildFloatingButton(
//                       icon: Icons.fullscreen_rounded,
//                       tooltip: 'Fullscreen',
//                       onTap: () {
//                         Get.snackbar(
//                           'Fullscreen',
//                           'Fullscreen mode activated',
//                           backgroundColor: cardColor,
//                           colorText: Colors.white,
//                           duration: const Duration(seconds: 1),
//                         );
//                       },
//                       accentCyan: const Color(0xFF00B4D8),
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//                     _buildFloatingButton(
//                       icon: Icons.my_location_rounded,
//                       tooltip: 'My Location',
//                       onTap: () => controller.requestLocationPermission(),
//                       accentCyan: const Color(0xFF00B4D8),
//                       cardColor: cardColor,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _buildFloatingButton({
//     required IconData icon,
//     required String tooltip,
//     required VoidCallback onTap,
//     required Color accentCyan,
//     required Color cardColor,
//   }) {
//     return Tooltip(
//       message: tooltip,
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(50),
//         child: BackdropFilter(
//           filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
//           child: Material(
//             color: Colors.transparent,
//             child: InkWell(
//               onTap: onTap,
//               borderRadius: BorderRadius.circular(50),
//               child: Container(
//                 padding: EdgeInsets.all(ResponsiveHelper.wp(3.2)),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: cardColor.withOpacity(0.4),
//                   border: Border.all(
//                     color: accentCyan.withOpacity(0.3),
//                     width: 1.5,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: accentCyan.withOpacity(0.2),
//                       blurRadius: 12,
//                       spreadRadius: 1,
//                     ),
//                   ],
//                 ),
//                 child: Icon(
//                   icon,
//                   color: accentCyan,
//                   size: ResponsiveHelper.responsiveText(20),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildErrorState(Color accentCyan, Color cardColor) {
//     return Center(
//       child: FadeTransition(
//         opacity: _fadeAnimation,
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.wp(6)),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2.5)),
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
//               child: Container(
//                 padding: EdgeInsets.all(ResponsiveHelper.wp(6)),
//                 decoration: BoxDecoration(
//                   color: cardColor.withOpacity(0.6),
//                   borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2.5)),
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.12),
//                     width: 1.5,
//                   ),
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(
//                       Icons.location_off_rounded,
//                       size: ResponsiveHelper.responsiveText(48),
//                       color: Colors.red.withOpacity(0.7),
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(2)),
//                     Text(
//                       'Street View Unavailable',
//                       style: TextStyle(
//                         fontFamily: 'Poppins',
//                         fontSize: ResponsiveHelper.responsiveText(18),
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1)),
//                     Text(
//                       controller.errorMessage.value,
//                       style: TextStyle(
//                         fontFamily: 'Poppins',
//                         fontSize: ResponsiveHelper.responsiveText(13),
//                         color: Colors.white70,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(2.5)),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Material(
//                             color: Colors.transparent,
//                             child: InkWell(
//                               onTap: () {
//                                 controller.hasError.value = false;
//                                 controller.initPanorama(
//                                   widget.wonder.latitude,
//                                   widget.wonder.longitude,
//                                 );
//                               },
//                               borderRadius: BorderRadius.circular(10),
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                   vertical: ResponsiveHelper.hp(1.5),
//                                 ),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   border: Border.all(
//                                     color: accentCyan,
//                                     width: 1.5,
//                                   ),
//                                 ),
//                                 child: Text(
//                                   'Retry',
//                                   style: TextStyle(
//                                     fontFamily: 'Poppins',
//                                     fontSize:
//                                         ResponsiveHelper.responsiveText(13),
//                                     fontWeight: FontWeight.w600,
//                                     color: accentCyan,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: ResponsiveHelper.wp(3)),
//                         Expanded(
//                           child: Material(
//                             color: Colors.transparent,
//                             child: InkWell(
//                               onTap: () => controller.openInMaps(
//                                 widget.wonder.latitude,
//                                 widget.wonder.longitude,
//                               ),
//                               borderRadius: BorderRadius.circular(10),
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                   vertical: ResponsiveHelper.hp(1.5),
//                                 ),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   color: accentCyan,
//                                 ),
//                                 child: Text(
//                                   'Google Maps',
//                                   style: TextStyle(
//                                     fontFamily: 'Poppins',
//                                     fontSize:
//                                         ResponsiveHelper.responsiveText(13),
//                                     fontWeight: FontWeight.w600,
//                                     color: const Color(0xFF0B132B),
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
