import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  Get.put(NavController());

  runApp(
    const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    ),
  );
}

class NavController extends GetxController {
  final selectedIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const pages = [
    'Home',
    'Members',
    'Events',
    'Alerts',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavController>();

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        title: const Text('Connected Pills Navigation'),
      ),
      body: Obx(
            () => Center(
          child: Text(
            pages[controller.selectedIndex.value],
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      bottomNavigationBar: const ConnectedPillsNav(),
    );
  }
}

class ConnectedPillsNav extends StatelessWidget {
  const ConnectedPillsNav({super.key});

  static const icons = [
    Icons.home_rounded,
    Icons.groups_rounded,
    Icons.calendar_month_rounded,
    Icons.notifications_none_rounded,
    Icons.person_outline_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavController>();

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(16),
        height: 90,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth =
                constraints.maxWidth / icons.length;

            return Obx(
                  () {
                final centerX =
                    controller.selectedIndex.value *
                        itemWidth +
                        itemWidth / 2;

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 18,
                      left: 0,
                      right: 0,
                      child: CustomPaint(
                        size: Size(
                          constraints.maxWidth,
                          56,
                        ),
                        painter: ConnectedPillPainter(
                          centerX: centerX,
                        ),
                      ),
                    ),

                    AnimatedPositioned(
                      duration: const Duration(
                        milliseconds: 300,
                      ),
                      curve: Curves.easeInOut,
                      left:
                      controller.selectedIndex.value *
                          itemWidth +
                          (itemWidth - 64) / 2,
                      top: 0,
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient:
                          const LinearGradient(
                            colors: [
                              Color(0xff6C3CFF),
                              Color(0xff4F22E8),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.deepPurple
                                  .withOpacity(.4),
                              blurRadius: 20,
                              offset:
                              const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          icons[controller
                              .selectedIndex.value],
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),

                    Row(
                      children: List.generate(
                        icons.length,
                            (index) {
                          final selected =
                              controller
                                  .selectedIndex
                                  .value ==
                                  index;

                          return Expanded(
                            child: GestureDetector(
                              onTap: () {
                                controller
                                    .changeTab(index);
                              },
                              child: SizedBox(
                                height: 90,
                                child: Center(
                                  child: AnimatedOpacity(
                                    duration:
                                    const Duration(
                                      milliseconds:
                                      250,
                                    ),
                                    opacity:
                                    selected
                                        ? 0
                                        : 1,
                                    child: Icon(
                                      icons[index],
                                      color:
                                      Colors.white,
                                      size: 26,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class ConnectedPillPainter
    extends CustomPainter {
  final double centerX;

  ConnectedPillPainter({
    required this.centerX,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xff2D1578)
      ..style = PaintingStyle.fill;

    const barHeight = 56.0;

    final path = Path();

    path.moveTo(28, barHeight);

    path.lineTo(centerX - 40, barHeight);

    path.quadraticBezierTo(
      centerX - 0,
      barHeight,
      centerX - 0,
      barHeight - 0,
    );

    path.quadraticBezierTo(
      centerX - 0,
      barHeight - 0,
      centerX,
      barHeight - 0,
    );

    path.quadraticBezierTo(
      centerX + 0,
      barHeight - 0,
      centerX + 0,
      barHeight - 0,
    );

    path.quadraticBezierTo(
      centerX + 0,
      barHeight,
      centerX + 0,
      barHeight,
    );

    path.lineTo(size.width - 28, barHeight);

    path.quadraticBezierTo(
      size.width,
      barHeight,
      size.width,
      barHeight / 2,
    );

    path.quadraticBezierTo(
      size.width,
      0,
      size.width - 28,
      0,
    );

    path.lineTo(28, 0);

    path.quadraticBezierTo(
      0,
      0,
      0,
      barHeight / 2,
    );

    path.quadraticBezierTo(
      0,
      barHeight,
      28,
      barHeight,
    );

    path.close();

    canvas.drawShadow(
      path,
      Colors.black26,
      12,
      true,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(
      ConnectedPillPainter oldDelegate) {
    return oldDelegate.centerX != centerX;
  }
}