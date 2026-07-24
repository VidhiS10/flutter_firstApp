// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'dart:ui';
// import 'package:google_street_view/google_street_view.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:first_app/office/sevenWonder/responsive_ui.dart';
// import 'package:first_app/office/sevenWonder/model.dart';
//
// class StreetView360Controller extends GetxController {
//   var isLoading = true.obs;
//   var hasError = false.obs;
//   var errorMessage = ''.obs;
//   var panoramaKey = const Key('panorama').obs;
//   var currentZoom = 0.0.obs;
//   var panoramaReady = false.obs;
//   //
//   late GoogleStreetViewPanoramaController panoramaController;
//
//   Future<void> initPanorama(double latitude, double longitude) async {
//     try {
//       isLoading.value = true;
//       hasError.value = false;
//       await Future.delayed(const Duration(milliseconds: 800));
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
//     panoramaController.animateTo(
//       zoom: 0.0,
//       tilt: 0,
//       bearing: 0,
//       duration: const Duration(milliseconds: 600),
//     );
//     currentZoom.value = 0.0;
//   }
//
//   void zoomIn() {
//     if (currentZoom.value < 2.0) {
//       currentZoom.value += 0.5;
//       panoramaController.animateTo(zoom: currentZoom.value);
//     }
//   }
//
//   void zoomOut() {
//     if (currentZoom.value > -2.0) {
//       currentZoom.value -= 0.5;
//       panoramaController.animateTo(zoom: currentZoom.value);
//     }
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
//     }
//   }
//
//   Future<void> getCurrentLocation() async {
//     try {
//       final position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.best,
//       );
//       panoramaController.animateTo(
//         zoom: 0.0,
//         bearing: 0,
//         tilt: 0,
//         duration: const Duration(milliseconds: 600),
//       );
//     } catch (e) {
//       Get.snackbar(
//         'Location',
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
//             // --- STREET VIEW PANORAMA ---
//             GoogleStreetViewPanorama(
//               key: controller.panoramaKey.value,
//               initialPosition: StreetViewPanoramaCamera(
//                 target: LatLng(widget.wonder.latitude, widget.wonder.longitude),
//                 zoom: 1.0,
//                 tilt: 0,
//                 bearing: 0,
//               ),
//               onStreetViewPanoramaCreated: (panoramaController) {
//                 controller.panoramaController = panoramaController;
//                 controller.panoramaReady.value = true;
//               },
//               onPanoramaCameraChange: (StreetViewPanoramaCamera camera) {
//                 controller.currentZoom.value = camera.zoom;
//               },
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
//                             // Wonder Image Thumbnail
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
//
//                             // Wonder Name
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
//
//                             // Description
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
//
//                             // Coordinates Row
//                             Row(
//                               children: [
//                                 Icon(
//                                   Icons.location_on_rounded,
//                                   color: accentCyan,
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
//                                       color: accentCyan,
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
//                     // Compass Button
//                     _buildFloatingButton(
//                       icon: Icons.explore_rounded,
//                       tooltip: 'Compass',
//                       onTap: () {
//                         controller.panoramaController.animateTo(
//                           bearing: 0,
//                           duration: const Duration(milliseconds: 600),
//                         );
//                       },
//                       accentCyan: accentCyan,
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//
//                     // Reset View Button
//                     _buildFloatingButton(
//                       icon: Icons.center_focus_strong_rounded,
//                       tooltip: 'Reset View',
//                       onTap: () => controller.resetView(),
//                       accentCyan: accentCyan,
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//
//                     // Zoom In Button
//                     _buildFloatingButton(
//                       icon: Icons.zoom_in_rounded,
//                       tooltip: 'Zoom In',
//                       onTap: () => controller.zoomIn(),
//                       accentCyan: accentCyan,
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//
//                     // Zoom Out Button
//                     _buildFloatingButton(
//                       icon: Icons.zoom_out_rounded,
//                       tooltip: 'Zoom Out',
//                       onTap: () => controller.zoomOut(),
//                       accentCyan: accentCyan,
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//
//                     // Fullscreen Button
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
//                       accentCyan: accentCyan,
//                       cardColor: cardColor,
//                     ),
//                     SizedBox(height: ResponsiveHelper.hp(1.2)),
//
//                     // My Location Button
//                     _buildFloatingButton(
//                       icon: Icons.my_location_rounded,
//                       tooltip: 'My Location',
//                       onTap: () => controller.requestLocationPermission(),
//                       accentCyan: accentCyan,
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
