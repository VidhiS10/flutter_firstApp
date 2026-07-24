import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import 'package:first_app/office/sevenWonder/responsive_ui.dart';
import 'package:first_app/office/sevenWonder/redirect_view.dart';
import 'package:first_app/office/sevenWonder/controller.dart';

class SevenWondersScreen extends StatelessWidget {
  const SevenWondersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ResponsiveHelper.init(context);
    final controller = Get.put(SevenWonderController());

    return Scaffold(
      backgroundColor: const Color(0xFF0B132B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C2541),
        elevation: 0,
        title: Text(
          'Seven Wonders',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: ResponsiveHelper.responsiveText(18),
            color: Colors.white,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0B132B), Color(0xFF1C2541)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF06B6D4)),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(ResponsiveHelper.wp(4.4)),
          itemCount: controller.wonders.length,
          itemBuilder: (context, index) {
            final wonder = controller.wonders[index];
            return GestureDetector(
              onTap: () =>
                  Get.to(() => SevenWonderDetailScreen(wonder: wonder)),
              child: Container(
                margin: EdgeInsets.only(bottom: ResponsiveHelper.hp(2.8)),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    ResponsiveHelper.hp(2.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF06B6D4).withOpacity(0.2),
                      blurRadius: ResponsiveHelper.responsivePadding(15),
                      offset: Offset(0, ResponsiveHelper.hp(0.8)),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    ResponsiveHelper.hp(2.5),
                  ),
                  child: Stack(
                    children: [
                      // Image
                      Image.asset(
                        'assets/sevenWonder/${wonder.image}',
                        height: ResponsiveHelper.hp(30),
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: ResponsiveHelper.hp(30),
                            color: const Color(0xFF1E293B),
                            child: const Icon(
                              Icons.image_not_supported,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                      // Glassmorphic Overlay with Blur
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                        child: Container(
                          height: ResponsiveHelper.hp(30),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.4),
                                Colors.black.withOpacity(0.7),
                              ],
                              stops: const [0.0, 0.5, 1.0],
                            ),
                          ),
                        ),
                      ),
                      // Card Info at Bottom
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.all(ResponsiveHelper.wp(4.4)),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.9),
                              ],
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                wonder.name,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: ResponsiveHelper.responsiveText(16),
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: ResponsiveHelper.hp(0.6)),
                              Text(
                                wonder.description.length > 50
                                    ? '${wonder.description.substring(0, 50)}...'
                                    : wonder.description,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: ResponsiveHelper.responsiveText(11),
                                  color: Colors.white70,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Tap indicator icon
                      Positioned(
                        top: ResponsiveHelper.hp(1.5),
                        right: ResponsiveHelper.wp(3.5),
                        child: Container(
                          padding: EdgeInsets.all(ResponsiveHelper.wp(2.0)),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.15),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          child: Icon(
                            Icons.arrow_forward,
                            color: const Color(0xFF06B6D4),
                            size: ResponsiveHelper.responsiveText(18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}