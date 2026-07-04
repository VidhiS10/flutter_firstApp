import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white10, // Deep premium dark background context
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CustomFluidNavBar(),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomFluidNavBar extends StatefulWidget {
  const CustomFluidNavBar({super.key});

  @override
  State<CustomFluidNavBar> createState() => _CustomFluidNavBarState();
}

class _CustomFluidNavBarState extends State<CustomFluidNavBar> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;

  late AnimationController _animationController;
  late Animation<double> _animation;
  double _previousXValue = -1.0;
  double _targetXValue = -1.0;

  final List<IconData> _navIcons = [
    Icons.home_filled,
    Icons.people_outline,
    Icons.calendar_month_outlined,
    Icons.notifications_none_outlined,
    Icons.person_outline,
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450), // Smooth organic fluid timing
    );
    _animation = Tween<double>(begin: -1.0, end: -1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTap(int index) {
    if (_selectedIndex == index) return;

    setState(() {
      _selectedIndex = index;
    });

    _previousXValue = _targetXValue;
    // Map index cleanly onto an alignment range from -1.0 to 1.0
    _targetXValue = -1.0 + (index * (2.0 / (_navIcons.length - 1)));

    _animation = Tween<double>(begin: _previousXValue, end: _targetXValue).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOutCubic),
    )..addListener(() {
      setState(() {});
    });

    _animationController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final double displayWidth = MediaQuery.of(context).size.width;
    final double barWidth = displayWidth * 0.92;
    final double barHeight = 64.0;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24.0),
        child: Center(
          child: Container(
            width: barWidth,
            height: barHeight + 40, // Expanded container padding box for fluid swelling bounds
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // 1. Fluid Metamorphic Liquid Canvas Background Shape
                Positioned.fill(
                  child: CustomPaint(
                    painter: ConnectedPillsPainter(
                      linearAlignmentX: _animationController.isAnimating ? _animation.value : _targetXValue,
                    ),
                  ),
                ),

                // 2. Interactive Foreground Elements Layer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(_navIcons.length, (index) {
                    final bool isSelected = _selectedIndex == index;

                    return Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _onTap(index),
                        child: Container(
                          height: barHeight + 40,
                          alignment: Alignment.center,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Subtle dividers showing between unselected segments
                              if (index < _navIcons.length - 1 && !isSelected && _selectedIndex != index + 1)
                                Positioned(
                                  right: 0,
                                  child: Container(
                                    height: 14,
                                    width: 1,
                                    color: Colors.white.withOpacity(0.06),
                                  ),
                                ),
                              // Bouncing scale effect for active layout target icon focus
                              AnimatedScale(
                                scale: isSelected ? 1.15 : 1.0,
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.bounceOut,
                                child: Icon(
                                  _navIcons[index],
                                  color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
                                  size: isSelected ? 26 : 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ConnectedPillsPainter extends CustomPainter {
  final double linearAlignmentX;

  ConnectedPillsPainter({required this.linearAlignmentX});

  @override
  void paint(Canvas canvas, Size size) {
    final double baseBarHeight = 64.0;
    final double centerY = size.height / 2;

    // Exact color maps extracted directly from your UI references
    final Paint basePillPaint = Paint()
      ..color = const Color(0xFF120338) // Ultra rich deep dark base purple
      ..style = PaintingStyle.fill;

    final Paint activeIndicatorPaint = Paint()
      ..color = const Color(0xFF4917B4) // Bright energetic tracker capsule purple
      ..style = PaintingStyle.fill;

    // Outer glow simulation to emulate the soft premium glassmorphism layout
    final Path shadowPath = Path();
    final double shadowPadding = 4.0;

    // Draw the baseline path tracking coordinates
    final double startX = baseBarHeight / 2;
    final double endX = size.width - (baseBarHeight / 2);
    final double currentActiveX = startX + ((linearAlignmentX + 1.0) / 2.0) * (endX - startX);

    final double baseRadius = baseBarHeight / 2;
    final double bulgeSwellMax = 14.0; // Vertical displacement dynamic swell height
    final double bulgeWidthFactor = 60.0; // Horizontal influence space spread

    final Path path = Path();

    // --- TOP EDGE RADIAL PATH GENERATION ---
    path.moveTo(0, centerY);
    path.arcTo(
      Rect.fromCircle(center: Offset(baseRadius, centerY), radius: baseRadius),
      math.pi,
      math.pi / 2,
      false,
    );

    // Right-bound processing control step points
    _drawFluidEdge(path, baseRadius, size.width - baseRadius, centerY, baseRadius, currentActiveX, bulgeWidthFactor, bulgeSwellMax, true);

    path.arcTo(
      Rect.fromCircle(center: Offset(size.width - baseRadius, centerY), radius: baseRadius),
      -math.pi / 2,
      math.pi / 2,
      false,
    );

    // --- BOTTOM EDGE RADIAL PATH GENERATION ---
    path.arcTo(
      Rect.fromCircle(center: Offset(size.width - baseRadius, centerY), radius: baseRadius),
      0,
      math.pi / 2,
      false,
    );

    _drawFluidEdge(path, size.width - baseRadius, baseRadius, centerY, baseRadius, currentActiveX, bulgeWidthFactor, bulgeSwellMax, false);

    path.arcTo(
      Rect.fromCircle(center: Offset(baseRadius, centerY), radius: baseRadius),
      math.pi / 2,
      math.pi / 2,
      false,
    );
    path.close();

    // Render smooth atmospheric ambient glow shadows below the capsule
    canvas.drawShadow(path, const Color(0xFF4917B4).withOpacity(0.4), 16, true);
    canvas.drawPath(path, basePillPaint);

    // --- INNER ACTIVE TRACKING GLOW CAPSULE ---
    // The active inner bubble scales down organically while moving fast to feel like fluid liquid mechanics
    canvas.drawCircle(
      Offset(currentActiveX, centerY),
      26.0,
      activeIndicatorPaint,
    );
  }

  void _drawFluidEdge(
      Path path,
      double fromX,
      double toX,
      double centerY,
      double baseRadius,
      double activeX,
      double widthFactor,
      double swellMax,
      bool isTopEdge,
      ) {
    final int sections = 40;
    final double step = (toX - fromX) / sections;

    for (int i = 1; i <= sections; i++) {
      double currentX = fromX + (step * i);
      double dist = (currentX - activeX).abs();

      double offsetHeight = 0.0;
      if (dist < widthFactor) {
        // Cosine dropoff calculation generates pristine organic gooey curvature
        double profile = 0.5 * (1.0 + math.cos((dist * math.pi) / widthFactor));
        offsetHeight = swellMax * profile;
      }

      double finalY = isTopEdge
          ? centerY - baseRadius - offsetHeight
          : centerY + baseRadius + offsetHeight;

      path.lineTo(currentX, finalY);
    }
  }

  @override
  bool shouldRepaint(covariant ConnectedPillsPainter oldDelegate) {
    return oldDelegate.linearAlignmentX != linearAlignmentX;
  }
}

/*import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: CustomFloatingNavBar(),
      ),
    );
  }
}

class CustomFloatingNavBar extends StatefulWidget {
  const CustomFloatingNavBar({super.key});

  @override
  State<CustomFloatingNavBar> createState() => _CustomFloatingNavBarState();
}

class _CustomFloatingNavBarState extends State<CustomFloatingNavBar> {
  int _selectedIndex = 0;

  // List of icons corresponding to your image
  final List<IconData> _navIcons = [
    Icons.home_filled,
    Icons.people_outline,
    Icons.calendar_month_outlined,
    Icons.notifications_none_outlined,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    // Get total screen width to make the bar responsive
    final double displayWidth = MediaQuery.of(context).size.width;
    // Calculate size allocations based on your UI's capsule dimensions
    final double barWidth = displayWidth * 0.92;
    final double barHeight = 70.0;
    final double indicatorSize = 60.0; // Size of the active circular highlight

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0), // Floating margin
        child: Container(
          width: barWidth,
          height: barHeight,
          // Constrain width so it looks like a floating capsule
          margin: EdgeInsets.symmetric(horizontal: displayWidth * 0.04),
          decoration: BoxDecoration(
            color: const Color(0xFF160A56), // Deep purple background
            borderRadius: BorderRadius.circular(35),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // 1. Sliding Background Indicator
              AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOutCubic,
                // Maps index smoothly across the horizontal alignment axis (-1.0 to 1.0)
                alignment: Alignment(
                  (-1.0 + (_selectedIndex * (2.0 / (_navIcons.length - 1)))),
                  0.0,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Container(
                    width: indicatorSize,
                    height: indicatorSize,
                    decoration: const BoxDecoration(
                      color: Color(0xFF421D9D), // Brighter purple active state
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),

              // 2. Interactive Navigation Icons Layer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(_navIcons.length, (index) {
                  final bool isSelected = _selectedIndex == index;

                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      child: Container(
                        height: barHeight,
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Main Icon
                            Icon(
                              _navIcons[index],
                              color: Colors.white,
                              size: isSelected ? 28 : 24,
                            ),
                            // Tiny vertical divider visible on unselected items
                            // (Matches the small subtle tick/lines in your mockup image)
                            if (index < _navIcons.length - 1 && !isSelected && _selectedIndex != index + 1)
                              Container(
                                margin: const EdgeInsets.only(left: 14),
                                height: 12,
                                width: 1,
                                color: Colors.white24,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/

/*import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Premium Connected Pills NavBar',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<NavItem> navItems = [
    NavItem(icon: Icons.home, label: 'Home'),
    NavItem(icon: Icons.people, label: 'Members'),
    NavItem(icon: Icons.calendar_today, label: 'Events'),
    NavItem(icon: Icons.notifications, label: 'Notifications'),
    NavItem(icon: Icons.person, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              navItems[_selectedIndex].label,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Selected: ${navItems[_selectedIndex].label}',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        child: PremiumConnectedPillsNavBar(
          items: navItems,
          selectedIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}

class NavItem {
  final IconData icon;
  final String label;

  NavItem({required this.icon, required this.label});
}

class PremiumConnectedPillsNavBar extends StatefulWidget {
  final List<NavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const PremiumConnectedPillsNavBar({
    Key? key,
    required this.items,
    required this.selectedIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  State<PremiumConnectedPillsNavBar> createState() =>
      _PremiumConnectedPillsNavBarState();
}

class _PremiumConnectedPillsNavBarState
    extends State<PremiumConnectedPillsNavBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFF3D2E7A), // Deep purple
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3D2E7A).withOpacity(0.35),
            blurRadius: 25,
            offset: const Offset(0, 12),
            spreadRadius: 3,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Animated background circle for selected item
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOutCubic,
            left: _calculateCirclePosition(),
            child: Container(
              padding: widget.selectedIndex ? EdgeInsets.all(5):EdgeInsets.zero ,
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: const Color(0xFF5B4B9E), // Lighter purple circle
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF5B4B9E).withOpacity(0.5),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
          ),
          // Icons Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              widget.items.length,
                  (index) => GestureDetector(
                onTap: () => widget.onTap(index),
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: Icon(
                    widget.items[index].icon,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _calculateCirclePosition() {
    final screenWidth = MediaQuery.of(context).size.width - 36; // Accounting for padding
    final itemWidth = screenWidth / widget.items.length;
    final circleRadius = 30.0;

    return (widget.selectedIndex * itemWidth) + (itemWidth / 2) - circleRadius;
  }
}*/
// import 'dart:ui';
//
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Premium Bottom Nav Collection',
//       theme: ThemeData(
//         useMaterial3: true,
//         colorSchemeSeed: Colors.deepPurple,
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final items = [
//       (
//       "Wave Navigation",
//       const WaveNavigationScreen(),
//       ),
//       (
//       "Center Focused Navigation",
//       const CenterFocusedScreen(),
//       ),
//       (
//       "Curved Arc Navigation",
//       const CurvedArcScreen(),
//       ),
//       (
//       "Glass Morphism Navigation",
//       const GlassmorphismScreen(),
//       ),
//       (
//       "Minimal Indicator Navigation",
//       const MinimalIndicatorScreen(),
//       ),
//       (
//       "Connected Pills Navigation",
//       const ConnectedPillsScreen(),
//       ),
//     ];
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Premium Bottom Navigation Collection",
//         ),
//       ),
//       body: ListView.separated(
//         padding: const EdgeInsets.all(20),
//         itemBuilder: (context, index) {
//           return ListTile(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//             tileColor: Colors.deepPurple.shade50,
//             title: Text(items[index].$1),
//             trailing: const Icon(Icons.arrow_forward_ios),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => items[index].$2,
//                 ),
//               );
//             },
//           );
//         },
//         separatorBuilder: (_, __) =>
//         const SizedBox(height: 12),
//         itemCount: items.length,
//       ),
//     );
//   }
// }
//
// class WaveNavigationScreen extends StatefulWidget {
//   const WaveNavigationScreen({super.key});
//
//   @override
//   State<WaveNavigationScreen> createState() =>
//       _WaveNavigationScreenState();
// }
//
// class _WaveNavigationScreenState
//     extends State<WaveNavigationScreen> {
//   int currentIndex = 0;
//
//   final pages = const [
//     Center(child: Text("Home")),
//     Center(child: Text("Members")),
//     Center(child: Text("Events")),
//     Center(child: Text("Alerts")),
//     Center(child: Text("Profile")),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: pages[currentIndex],
//       bottomNavigationBar: WaveBottomNav(
//         currentIndex: currentIndex,
//         onTap: (index) {
//           setState(() {
//             currentIndex = index;
//           });
//         },
//       ),
//     );
//   }
// }
// class CenterFocusedScreen extends StatefulWidget {
//   const CenterFocusedScreen({super.key});
//
//   @override
//   State<CenterFocusedScreen> createState() =>
//       _CenterFocusedScreenState();
// }
//
// class _CenterFocusedScreenState
//     extends State<CenterFocusedScreen> {
//   int index = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text(
//           "Selected : $index",
//           style: const TextStyle(fontSize: 25),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         child: const Icon(Icons.calendar_month),
//       ),
//       floatingActionButtonLocation:
//       FloatingActionButtonLocation.centerDocked,
//       bottomNavigationBar: BottomAppBar(
//         shape: const CircularNotchedRectangle(),
//         child: SizedBox(
//           height: 70,
//           child: Row(
//             mainAxisAlignment:
//             MainAxisAlignment.spaceAround,
//             children: [
//               IconButton(
//                 onPressed: () => setState(() => index = 0),
//                 icon: const Icon(Icons.home),
//               ),
//               IconButton(
//                 onPressed: () => setState(() => index = 1),
//                 icon: const Icon(Icons.people),
//               ),
//               const SizedBox(width: 40),
//               IconButton(
//                 onPressed: () => setState(() => index = 2),
//                 icon: const Icon(Icons.notifications),
//               ),
//               IconButton(
//                 onPressed: () => setState(() => index = 3),
//                 icon: const Icon(Icons.person),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// class CurvedArcScreen extends StatefulWidget {
//   const CurvedArcScreen({super.key});
//
//   @override
//   State<CurvedArcScreen> createState() =>
//       _CurvedArcScreenState();
// }
//
// class _CurvedArcScreenState
//     extends State<CurvedArcScreen> {
//   int currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text(
//           "Tab $currentIndex",
//           style: const TextStyle(fontSize: 30),
//         ),
//       ),
//       bottomNavigationBar: CurvedArcNav(
//         currentIndex: currentIndex,
//         onTap: (index) {
//           setState(() {
//             currentIndex = index;
//           });
//         },
//       ),
//     );
//   }
// }
// class GlassmorphismScreen extends StatefulWidget {
//   const GlassmorphismScreen({super.key});
//
//   @override
//   State<GlassmorphismScreen> createState() =>
//       _GlassmorphismScreenState();
// }
//
// class _GlassmorphismScreenState
//     extends State<GlassmorphismScreen> {
//   int selected = 0;
//
//   final icons = [
//     Icons.home,
//     Icons.people,
//     Icons.calendar_month,
//     Icons.notifications,
//     Icons.person,
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text(
//           "Glass Tab $selected",
//           style: const TextStyle(fontSize: 25),
//         ),
//       ),
//       extendBody: true,
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(16),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(30),
//           child: BackdropFilter(
//             filter:
//             ImageFilter.blur(sigmaX: 15, sigmaY: 15),
//             child: Container(
//               height: 70,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(.2),
//                 borderRadius:
//                 BorderRadius.circular(30),
//               ),
//               child: Row(
//                 mainAxisAlignment:
//                 MainAxisAlignment.spaceAround,
//                 children: List.generate(
//                   icons.length,
//                       (index) => IconButton(
//                     onPressed: () {
//                       setState(() {
//                         selected = index;
//                       });
//                     },
//                     icon: Icon(
//                       icons[index],
//                       color: selected == index
//                           ? Colors.deepPurple
//                           : Colors.grey,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// class MinimalIndicatorScreen extends StatefulWidget {
//   const MinimalIndicatorScreen({super.key});
//
//   @override
//   State<MinimalIndicatorScreen> createState() =>
//       _MinimalIndicatorScreenState();
// }
//
// class _MinimalIndicatorScreenState
//     extends State<MinimalIndicatorScreen> {
//   int index = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text(
//           "Page $index",
//           style: const TextStyle(fontSize: 25),
//         ),
//       ),
//       bottomNavigationBar: NavigationBar(
//         selectedIndex: index,
//         onDestinationSelected: (value) {
//           setState(() {
//             index = value;
//           });
//         },
//         destinations: const [
//           NavigationDestination(
//             icon: Icon(Icons.home),
//             label: "Home",
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.people),
//             label: "Members",
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.event),
//             label: "Events",
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.notifications),
//             label: "Alerts",
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.person),
//             label: "Profile",
//           ),
//         ],
//       ),
//     );
//   }
// }
// class ConnectedPillsScreen extends StatefulWidget {
//   const ConnectedPillsScreen({super.key});
//
//   @override
//   State<ConnectedPillsScreen> createState() =>
//       _ConnectedPillsScreenState();
// }
//
// class _ConnectedPillsScreenState
//     extends State<ConnectedPillsScreen> {
//   int currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text(
//           "Tab $currentIndex",
//           style: const TextStyle(fontSize: 28),
//         ),
//       ),
//       bottomNavigationBar: PillsNav(
//         currentIndex: currentIndex,
//         onTap: (index) {
//           setState(() {
//             currentIndex = index;
//           });
//         },
//       ),
//     );
//   }
// }
// class WavePainter extends CustomPainter {
//   final double centerX;
//
//   WavePainter(this.centerX);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.deepPurple
//       ..style = PaintingStyle.fill;
//
//     final path = Path();
//
//     path.moveTo(0, 0);
//
//     path.lineTo(centerX - 50, 0);
//
//     path.quadraticBezierTo(
//       centerX - 25,
//       0,
//       centerX - 20,
//       20,
//     );
//
//     path.quadraticBezierTo(
//       centerX,
//       50,
//       centerX + 20,
//       20,
//     );
//
//     path.quadraticBezierTo(
//       centerX + 25,
//       0,
//       centerX + 50,
//       0,
//     );
//
//     path.lineTo(size.width, 0);
//     path.lineTo(size.width, size.height);
//     path.lineTo(0, size.height);
//
//     path.close();
//
//     canvas.drawShadow(
//       path,
//       Colors.black,
//       8,
//       true,
//     );
//
//     canvas.drawPath(path, paint);
//   }
//
//   @override
//   bool shouldRepaint(covariant WavePainter oldDelegate) {
//     return oldDelegate.centerX != centerX;
//   }
// }
// class ArcPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.deepPurple
//       ..style = PaintingStyle.fill;
//
//     final path = Path();
//
//     path.moveTo(0, 30);
//
//     path.quadraticBezierTo(
//       size.width / 2,
//       -30,
//       size.width,
//       30,
//     );
//
//     path.lineTo(size.width, size.height);
//     path.lineTo(0, size.height);
//
//     path.close();
//
//     canvas.drawShadow(
//       path,
//       Colors.black26,
//       8,
//       true,
//     );
//
//     canvas.drawPath(path, paint);
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }
// class WaveBottomNav extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;
//
//   const WaveBottomNav({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });
//
//   static const icons = [
//     Icons.home,
//     Icons.people,
//     Icons.event,
//     Icons.notifications,
//     Icons.person,
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 80,
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           final itemWidth =
//               constraints.maxWidth / icons.length;
//
//           final centerX =
//               itemWidth * currentIndex + itemWidth / 2;
//
//           return Stack(
//             children: [
//               CustomPaint(
//                 size: Size(
//                   constraints.maxWidth,
//                   80,
//                 ),
//                 painter: WavePainter(centerX),
//               ),
//               Row(
//                 children: List.generate(
//                   icons.length,
//                       (index) {
//                     return Expanded(
//                       child: InkWell(
//                         onTap: () => onTap(index),
//                         child: Icon(
//                           icons[index],
//                           color: currentIndex == index
//                               ? Colors.white
//                               : Colors.white70,
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
// class CurvedArcNav extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;
//
//   const CurvedArcNav({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });
//
//   static const icons = [
//     Icons.home,
//     Icons.people,
//     Icons.event,
//     Icons.notifications,
//     Icons.person,
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 90,
//       child: Stack(
//         alignment: Alignment.bottomCenter,
//         children: [
//           CustomPaint(
//             size: const Size(
//               double.infinity,
//               90,
//             ),
//             painter: ArcPainter(),
//           ),
//           Row(
//             mainAxisAlignment:
//             MainAxisAlignment.spaceEvenly,
//             children: List.generate(
//               icons.length,
//                   (index) {
//                 return IconButton(
//                   onPressed: () => onTap(index),
//                   icon: Icon(
//                     icons[index],
//                     color: currentIndex == index
//                         ? Colors.white
//                         : Colors.white70,
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// class PillsNav extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;
//
//   const PillsNav({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });
//
//   static const icons = [
//     Icons.home_rounded,
//     Icons.people_alt_rounded,
//     Icons.calendar_month_rounded,
//     Icons.notifications_rounded,
//     Icons.person_rounded,
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       height: 80,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           Positioned.fill(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.deepPurple,
//                 borderRadius:
//                 BorderRadius.circular(40),
//                 boxShadow: const [
//                   BoxShadow(
//                     blurRadius: 15,
//                     offset: Offset(0, 6),
//                     color: Colors.black26,
//                   )
//                 ],
//               ),
//             ),
//           ),
//
//           Row(
//             mainAxisAlignment:
//             MainAxisAlignment.spaceAround,
//             children: List.generate(
//               icons.length,
//                   (index) {
//                 final selected =
//                     index == currentIndex;
//
//                 return GestureDetector(
//                   onTap: () => onTap(index),
//                   child: AnimatedContainer(
//                     duration:
//                     const Duration(milliseconds: 250),
//                     width: selected ? 60 : 50,
//                     height: selected ? 60 : 50,
//                     decoration: BoxDecoration(
//                       color: selected
//                           ? Colors.white
//                           : Colors.transparent,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       icons[index],
//                       color: selected
//                           ? Colors.deepPurple
//                           : Colors.white,
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

///whole design given by claude
/*
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Connected Pills Navigation',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF353080),
        fontFamily: 'Plus Jakarta Sans',
      ),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<IconData> navIcons = [
    Icons.home_rounded,
    Icons.people_rounded,
    Icons.calendar_today_rounded,
    Icons.notifications_rounded,
    Icons.person_rounded,
  ];

  final List<String> navLabels = [
    'Home',
    'Members',
    'Events',
    'Alerts',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF353080),
        title: Text(
          navLabels[_selectedIndex],
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: false,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: _buildScreenContent(_selectedIndex),
      ),
      bottomNavigationBar: _buildConnectedPillsNav(),
    );
  }

  // Build Connected Pills Bottom Navigation
  Widget _buildConnectedPillsNav() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Container(
        height: 68,
        decoration: BoxDecoration(
          color: const Color(0xFF353080),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF353080).withOpacity(0.3),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: List.generate(
            navIcons.length,
                (index) => _buildNavItem(index),
          ),
        ),
      ),
    );
  }

  // Build individual nav item
  Widget _buildNavItem(int index) {
    bool isSelected = index == _selectedIndex;
    bool isLast = index == navIcons.length - 1;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        behavior: HitTestBehavior.opaque,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              right: isLast
                  ? BorderSide.none
                  : BorderSide(
                color: Colors.white.withOpacity(0.15),
                width: 1,
              ),
            ),
          ),
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.symmetric(
                horizontal: isSelected ? 12 : 0,
                vertical: 0,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.3)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                navIcons[index],
                color: isSelected
                    ? Colors.white
                    : Colors.white.withOpacity(0.5),
                size: isSelected ? 22 : 20,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Build screen content based on selected index
  Widget _buildScreenContent(int index) {
    switch (index) {
      case 0:
        return const HomeScreenContent();
      case 1:
        return const MembersScreenContent();
      case 2:
        return const EventsScreenContent();
      case 3:
        return const AlertsScreenContent();
      case 4:
        return const ProfileScreenContent();
      default:
        return const HomeScreenContent();
    }
  }
}

// Home Screen Content
class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF353080), Color(0xFF4B45A0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome Back! 👋',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Here\'s what\'s happening in your community',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Recent Announcement
            const Text(
              'Recent Announcement',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1635),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFE8E7F4),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF4EA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.notifications_rounded,
                          color: Color(0xFFD8710E),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'New Community Guidelines',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1635),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Please read the updated guidelines carefully.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF5A587A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Quick Actions
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1635),
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _buildQuickAction(
                  Icons.chat_rounded,
                  'Messages',
                  const Color(0xFF353080),
                ),
                _buildQuickAction(
                  Icons.calendar_today_rounded,
                  'Events',
                  const Color(0xFF14B8A6),
                ),
                _buildQuickAction(
                  Icons.photo_rounded,
                  'Gallery',
                  const Color(0xFFF59E0B),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE8E7F4),
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1635),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// Members Screen Content
class MembersScreenContent extends StatelessWidget {
  const MembersScreenContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 8,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFE8E7F4),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF353080).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: Color(0xFF353080),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Member ${index + 1}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1635),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Active member',
                      style: TextStyle(
                        fontSize: 11,
                        color: const Color(0xFF5A587A).withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF353080).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'View',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF353080),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Events Screen Content
class EventsScreenContent extends StatelessWidget {
  const EventsScreenContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildEventCard(
          'Annual General Meeting',
          '24 May 2025 • 10:00 AM',
          'Community Hall',
          const Color(0xFF353080),
        ),
        const SizedBox(height: 12),
        _buildEventCard(
          'Community Cleanup',
          '31 May 2025 • 08:00 AM',
          'Central Park',
          const Color(0xFF14B8A6),
        ),
        const SizedBox(height: 12),
        _buildEventCard(
          'Monthly Meetup',
          '07 June 2025 • 06:00 PM',
          'Community Center',
          const Color(0xFFF59E0B),
        ),
      ],
    );
  }

  Widget _buildEventCard(
      String title,
      String dateTime,
      String location,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE8E7F4),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.calendar_today_rounded, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1635),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  dateTime,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF5A587A),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 12,
                      color: Color(0xFF5A587A),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      location,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF5A587A),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Alerts Screen Content
class AlertsScreenContent extends StatelessWidget {
  const AlertsScreenContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildAlertCard(
          'Important Update',
          'System maintenance scheduled for tomorrow',
          const Color(0xFFD8710E),
          Icons.info_rounded,
        ),
        const SizedBox(height: 12),
        _buildAlertCard(
          'Security Alert',
          'New login detected from a different device',
          const Color(0xFFC0392B),
          Icons.security_rounded,
        ),
        const SizedBox(height: 12),
        _buildAlertCard(
          'Payment Reminder',
          'Your membership renewal is due on June 30',
          const Color(0xFF353080),
          Icons.notifications_rounded,
        ),
      ],
    );
  }

  Widget _buildAlertCard(
      String title,
      String message,
      Color color,
      IconData icon,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 11,
                    color: const Color(0xFF5A587A).withOpacity(0.8),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Profile Screen Content
class ProfileScreenContent extends StatelessWidget {
  const ProfileScreenContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF353080), Color(0xFF4B45A0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border:
                      Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'John Doe',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'john@example.com',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Member since 2023',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Profile Options
            _buildProfileOption(
              Icons.settings_rounded,
              'Settings',
              'Manage your preferences',
            ),
            const SizedBox(height: 12),
            _buildProfileOption(
              Icons.shield_rounded,
              'Privacy & Security',
              'Control your privacy settings',
            ),
            const SizedBox(height: 12),
            _buildProfileOption(
              Icons.help_rounded,
              'Help & Support',
              'Get help and contact support',
            ),
            const SizedBox(height: 12),
            _buildProfileOption(
              Icons.logout_rounded,
              'Logout',
              'Sign out of your account',
              isLogout: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
      IconData icon,
      String title,
      String subtitle, {
        bool isLogout = false,
      }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE8E7F4),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isLogout
                  ? const Color(0xFFC0392B).withOpacity(0.1)
                  : const Color(0xFF353080).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isLogout ? const Color(0xFFC0392B) : const Color(0xFF353080),
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isLogout
                        ? const Color(0xFFC0392B)
                        : const Color(0xFF1A1635),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF5A587A),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded,
              size: 16, color: Color(0xFF5A587A)),
        ],
      ),
    );
  }
}*/