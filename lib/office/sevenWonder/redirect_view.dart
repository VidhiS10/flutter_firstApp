import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import 'package:first_app/office/sevenWonder/responsive_ui.dart';
import 'package:first_app/office/sevenWonder/model.dart';

class SevenWonderDetailScreen extends StatefulWidget {
  final SevenWonder wonder;

  const SevenWonderDetailScreen({super.key, required this.wonder});

  @override
  State<SevenWonderDetailScreen> createState() =>
      _SevenWonderDetailScreenState();
}

class _SevenWonderDetailScreenState extends State<SevenWonderDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ResponsiveHelper.init(context);

    // Color Palette
    const backgroundColor = Color(0xFF0B132B);
    const cardColor = Color(0xFF1C2541);
    const accentCyan = Color(0xFF00B4D8);
    const accentBlue = Color(0xFF0077B6);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HERO IMAGE SECTION ---
            Stack(
              children: [


                // Multi-stop Gradient Overlay for smooth readability
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(ResponsiveHelper.hp(3.5)),
                      bottomRight: Radius.circular(ResponsiveHelper.hp(3.5)),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.5),
                            Colors.transparent,
                            backgroundColor.withOpacity(0.85),
                            backgroundColor,
                          ],
                          stops: const [0.0, 0.35, 0.8, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),

                // Top Floating Bar (Back Button)

                // --- HERO SECTION WITH RECTANGULAR IMAGE CARD ---
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ResponsiveHelper.wp(4),
                      vertical: ResponsiveHelper.hp(1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Bar: Back Button & Title Badge
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Back Button
                            ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                                child: Material(
                                  color: Colors.white.withOpacity(0.08),
                                  child: InkWell(
                                    onTap: () => Get.back(),
                                    borderRadius: BorderRadius.circular(50),
                                    child: Container(
                                      padding: EdgeInsets.all(ResponsiveHelper.wp(2.5)),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.15),
                                          width: 1,
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.arrow_back_ios_new_rounded,
                                        color: Colors.white,
                                        size: ResponsiveHelper.responsiveText(18),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Wonder Category Badge
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: ResponsiveHelper.wp(3.5),
                                vertical: ResponsiveHelper.hp(0.8),
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF00B4D8).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFF00B4D8).withOpacity(0.4),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'WONDER OF THE WORLD',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: ResponsiveHelper.responsiveText(9),
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF00B4D8),
                                  letterSpacing: 1.1,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: ResponsiveHelper.hp(2)),

                        // Rectangular Image Card Frame
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2.5)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.4),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                                BoxShadow(
                                  color: const Color(0xFF00B4D8).withOpacity(0.15),
                                  blurRadius: 15,
                                  spreadRadius: -2,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2.5)),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.12),
                                    width: 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2.5)),
                                ),
                                child: AspectRatio(
                                  aspectRatio: 16 / 10, // Perfect rectangular framing for wide shots
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      // Rectangular Wide Image
                                      Image.asset(
                                        'assets/sevenWonder/${widget.wonder.image}',
                                        fit: BoxFit.cover,
                                        alignment: Alignment.center,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: const Color(0xFF1C2541),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.image_not_supported_outlined,
                                                  color: Colors.white38,
                                                  size: ResponsiveHelper.responsiveText(40),
                                                ),
                                                SizedBox(height: ResponsiveHelper.hp(1)),
                                                Text(
                                                  'Image Not Found',
                                                  style: TextStyle(
                                                    color: Colors.white38,
                                                    fontSize: ResponsiveHelper.responsiveText(12),
                                                    fontFamily: 'Poppins',
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),

                                      // Gradient Shadow Overlay at the bottom of the card
                                      Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              Colors.transparent,
                                              Colors.black.withOpacity(0.7),
                                            ],
                                            stops: const [0.5, 1.0],
                                          ),
                                        ),
                                      ),

                                      // Wonder Title directly inside the image card bottom
                                      Positioned(
                                        bottom: ResponsiveHelper.hp(1.5),
                                        left: ResponsiveHelper.wp(4),
                                        right: ResponsiveHelper.wp(4),
                                        child: Text(
                                          widget.wonder.name,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: ResponsiveHelper.responsiveText(22),
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                            shadows: [
                                              Shadow(
                                                color: Colors.black.withOpacity(0.8),
                                                blurRadius: 8,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),


              ],
            ),

            // --- CONTENT SECTION ---
            SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.wp(5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: ResponsiveHelper.hp(1.5)),

                      // Description Glass Card
                      ClipRRect(
                        borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2)),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(ResponsiveHelper.wp(4.5)),
                            decoration: BoxDecoration(
                              color: cardColor.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2)),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.08),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Overview',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: ResponsiveHelper.responsiveText(14),
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: ResponsiveHelper.hp(1)),
                                Text(
                                  widget.wonder.description,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: ResponsiveHelper.responsiveText(13),
                                    color: Colors.white.withOpacity(0.75),
                                    height: 1.6,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.hp(3.0)),

                      // Location Header
                      Row(
                        children: [
                          Icon(
                            Icons.explore_outlined,
                            size: ResponsiveHelper.responsiveText(16),
                            color: accentCyan,
                          ),
                          SizedBox(width: ResponsiveHelper.wp(2)),
                          Text(
                            'LOCATION COORDINATES',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: ResponsiveHelper.responsiveText(11),
                              color: const Color(0xFF94A3B8),
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ResponsiveHelper.hp(1.5)),

                      // Coordinate Cards Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildInfoCard(
                              icon: Icons.north_east_rounded,
                              label: 'LATITUDE',
                              value: widget.wonder.latitude.toStringAsFixed(4),
                              accentColor: accentCyan,
                              cardBg: cardColor,
                            ),
                          ),
                          SizedBox(width: ResponsiveHelper.wp(3)),
                          Expanded(
                            child: _buildInfoCard(
                              icon: Icons.south_east_rounded,
                              label: 'LONGITUDE',
                              value: widget.wonder.longitude.toStringAsFixed(4),
                              accentColor: accentBlue,
                              cardBg: cardColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ResponsiveHelper.hp(3.5)),

                      // 3D View Button (Gradient + Shadow Glow)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2)),
                          gradient: const LinearGradient(
                            colors: [accentCyan, accentBlue],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: accentCyan.withOpacity(0.35),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2)),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Row(
                                    children: [
                                      Icon(Icons.public, color: Colors.white),
                                      SizedBox(width: 10),
                                      Text('3D Globe Feature Coming Soon!'),
                                    ],
                                  ),
                                  backgroundColor: cardColor,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: ResponsiveHelper.hp(2.0),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.public_rounded,
                                    color: Colors.white,
                                    size: ResponsiveHelper.responsiveText(20),
                                  ),
                                  SizedBox(width: ResponsiveHelper.wp(2.5)),
                                  Text(
                                    'View in 3D Globe',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: ResponsiveHelper.responsiveText(14),
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.hp(4.0)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color accentColor,
    required Color cardBg,
  }) {
    return Container(
      padding: EdgeInsets.all(ResponsiveHelper.wp(4)),
      decoration: BoxDecoration(
        color: cardBg.withOpacity(0.6),
        borderRadius: BorderRadius.circular(ResponsiveHelper.hp(2)),
        border: Border.all(
          color: accentColor.withOpacity(0.25),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: ResponsiveHelper.responsiveText(10),
                  color: const Color(0xFF94A3B8),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              Container(
                padding: EdgeInsets.all(ResponsiveHelper.wp(1.5)),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accentColor.withOpacity(0.12),
                ),
                child: Icon(
                  icon,
                  color: accentColor,
                  size: ResponsiveHelper.responsiveText(14),
                ),
              ),
            ],
          ),
          SizedBox(height: ResponsiveHelper.hp(0.8)),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: ResponsiveHelper.responsiveText(17),
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}