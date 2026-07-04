
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const WaveNavPage(),
      const CenterFocusedPage(),
      const CurvedArcPage(),
      const GlassPage(),
      const MinimalPage(),
      const PillsPage(),
    ];

    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(title: const Text('6 Navigation Designs')),
        body: TabBarView(children: pages),
        bottomNavigationBar: const TabBar(
          isScrollable: true,
          tabs: [
            Tab(text: "Wave"),
            Tab(text: "Center"),
            Tab(text: "Arc"),
            Tab(text: "Glass"),
            Tab(text: "Minimal"),
            Tab(text: "Pills"),
          ],
        ),
      ),
    );
  }
}

Widget demo(String title)=>Center(child: Text(title,style: const TextStyle(fontSize: 28)));

class WaveNavPage extends StatefulWidget{
  const WaveNavPage({super.key});
  @override State<WaveNavPage> createState()=>_WaveNavPageState();
}
class _WaveNavPageState extends State<WaveNavPage>{
  int index=0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: demo("Wave Navigation"),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex:index,
        onTap:(i)=>setState(()=>index=i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home),label:'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people),label:'Members'),
          BottomNavigationBarItem(icon: Icon(Icons.event),label:'Events'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications),label:'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.person),label:'Profile'),
        ],
      ),
    );
  }
}

class CenterFocusedPage extends StatefulWidget{
  const CenterFocusedPage({super.key});
  @override State<CenterFocusedPage> createState()=>_CenterFocusedPageState();
}
class _CenterFocusedPageState extends State<CenterFocusedPage>{
  int index=2;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: demo("Center Focused"),
      floatingActionButton: FloatingActionButton(
        onPressed:(){},
        child: const Icon(Icons.calendar_month),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Icon(Icons.home),Icon(Icons.group),
            SizedBox(width:40),
            Icon(Icons.notifications),Icon(Icons.person)
          ],
        ),
      ),
    );
  }
}

class CurvedArcPage extends StatelessWidget{
  const CurvedArcPage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: demo("Curved Arc"),
      bottomNavigationBar: Container(
        height:70,
        decoration: const BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:[
            Icon(Icons.home,color: Colors.white),
            Icon(Icons.people,color: Colors.white),
            Icon(Icons.more_horiz,color: Colors.white),
            Icon(Icons.notifications,color: Colors.white),
            Icon(Icons.person,color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class GlassPage extends StatelessWidget{
  const GlassPage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: demo("Glass Morphism"),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.8),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children:[
            Icon(Icons.home),
            Icon(Icons.people),
            Icon(Icons.calendar_month),
            Icon(Icons.notifications),
            Icon(Icons.person),
          ],
        ),
      ),
    );
  }
}

class MinimalPage extends StatelessWidget{
  const MinimalPage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: demo("Minimal Indicator"),
      bottomNavigationBar:  NavigationBar(
        destinations:[
          NavigationDestination(icon: Icon(Icons.home), label:'Home'),
          NavigationDestination(icon: Icon(Icons.people), label:'Members'),
          NavigationDestination(icon: Icon(Icons.event), label:'Events'),
          NavigationDestination(icon: Icon(Icons.notifications), label:'Alerts'),
          NavigationDestination(icon: Icon(Icons.person), label:'Profile'),
        ],
      ),
    );
  }
}

class PillsPage extends StatelessWidget{
  const PillsPage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: demo("Connected Pills"),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.symmetric(vertical:12),
        decoration: BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(40),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:[
            CircleAvatar(child: Icon(Icons.home)),
            Icon(Icons.people,color: Colors.white),
            Icon(Icons.event,color: Colors.white),
            Icon(Icons.notifications,color: Colors.white),
            Icon(Icons.person,color: Colors.white),
          ],
        ),
      ),
    );
  }
}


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
//       title: 'Connected Pills Navigation',
//       theme: ThemeData(
//         useMaterial3: true,
//       ),
//       home: const HomePage(),
//     );
//   }
// }
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   int selectedIndex = 0;
//
//   final pages = [
//     const ScreenWidget(
//       title: "Home Screen",
//       color: Colors.deepPurple,
//     ),
//     const ScreenWidget(
//       title: "Members Screen",
//       color: Colors.orange,
//     ),
//     const ScreenWidget(
//       title: "Events Screen",
//       color: Colors.green,
//     ),
//     const ScreenWidget(
//       title: "Alerts Screen",
//       color: Colors.red,
//     ),
//     const ScreenWidget(
//       title: "Profile Screen",
//       color: Colors.blue,
//     ),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF7F7FC),
//       body: pages[selectedIndex],
//
//       // bottomNavigationBar: Container(
//       //   margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
//       //   height: 75,
//       //   decoration: BoxDecoration(
//       //     color: const Color(0xff312783),
//       //     borderRadius: BorderRadius.circular(40),
//       //     boxShadow: [
//       //       BoxShadow(
//       //         color: Colors.deepPurple.withOpacity(.25),
//       //         blurRadius: 20,
//       //         offset: const Offset(0, 10),
//       //       )
//       //     ],
//       //   ),
//       //   child: Row(
//       //     mainAxisAlignment: MainAxisAlignment.spaceAround,
//       //     children: [
//       //       navItem(
//       //         index: 0,
//       //         icon: Icons.home_outlined,
//       //         activeIcon: Icons.home,
//       //         title: "Home",
//       //       ),
//       //       navItem(
//       //         index: 1,
//       //         icon: Icons.groups_outlined,
//       //         activeIcon: Icons.groups,
//       //         title: "Members",
//       //       ),
//       //       navItem(
//       //         index: 2,
//       //         icon: Icons.event_outlined,
//       //         activeIcon: Icons.event,
//       //         title: "Events",
//       //       ),
//       //       navItem(
//       //         index: 3,
//       //         icon: Icons.notifications_outlined,
//       //         activeIcon: Icons.notifications,
//       //         title: "Alerts",
//       //       ),
//       //       navItem(
//       //         index: 4,
//       //         icon: Icons.person_outline,
//       //         activeIcon: Icons.person,
//       //         title: "Profile",
//       //       ),
//       //     ],
//       //   ),
//       // ),
//     );
//   }
//
//   Widget navItem({
//     required int index,
//     required IconData icon,
//     required IconData activeIcon,
//     required String title,
//   }) {
//     bool isSelected = selectedIndex == index;
//
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedIndex = index;
//         });
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         width: isSelected ? 60 : 50,
//         height: isSelected ? 60 : 50,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: isSelected
//               ? const Color(0xff4B45A0)
//               : Colors.transparent,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               isSelected ? activeIcon : icon,
//               color: Colors.white,
//               size: 24,
//             ),
//             const SizedBox(height: 2),
//             Text(
//               title,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: isSelected ? 10 : 9,
//                 fontWeight: FontWeight.w500,
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class ScreenWidget extends StatelessWidget {
//   final String title;
//   final Color color;
//
//   const ScreenWidget({
//     super.key,
//     required this.title,
//     required this.color,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         width: 220,
//         height: 220,
//         decoration: BoxDecoration(
//           color: color.withOpacity(.1),
//           borderRadius: BorderRadius.circular(25),
//         ),
//         child: Center(
//           child: Text(
//             title,
//             style: TextStyle(
//               color: color,
//               fontSize: 25,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
/*
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Connected Pills Navigation',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    DemoScreen(
      title: "Home Screen",
      color: Color(0xff6750A4),
    ),
    DemoScreen(
      title: "Members Screen",
      color: Color(0xffD97706),
    ),
    DemoScreen(
      title: "Events Screen",
      color: Color(0xff16A34A),
    ),
    DemoScreen(
      title: "Alerts Screen",
      color: Color(0xffDC2626),
    ),
    DemoScreen(
      title: "Profile Screen",
      color: Color(0xff2563EB),
    ),
  ];

  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.groups_rounded,
    Icons.event_rounded,
    Icons.notifications_rounded,
    Icons.person_rounded,
  ];

  final List<String> labels = [
    "Home",
    "Members",
    "Events",
    "Alerts",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7FC),

      body: pages[currentIndex],

      // // Replace this with ConnectedPillBottomBar in Part 2
      // bottomNavigationBar: Container(
      //   height: 90,
      //   margin: const EdgeInsets.all(20),
      //   decoration: BoxDecoration(
      //     color: const Color(0xff312783),
      //     borderRadius: BorderRadius.circular(35),
      //   ),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //     children: List.generate(
      //       icons.length,
      //           (index) => IconButton(
      //         onPressed: () {
      //           setState(() {
      //             currentIndex = index;
      //           });
      //         },
      //         icon: Icon(
      //           icons[index],
      //           color: index == currentIndex
      //               ? Colors.white
      //               : Colors.white54,
      //         ),
      //       ),
      //     ),
      //   ),
      // ),

      bottomNavigationBar: ConnectedPillBottomBar(
        currentIndex: currentIndex,
        icons: icons,
        labels: labels,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}

class DemoScreen extends StatelessWidget {
  final String title;
  final Color color;

  const DemoScreen({
    super.key,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 240,
        height: 240,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class ConnectedPillBottomBar extends StatelessWidget {
  final int currentIndex;
  final List<IconData> icons;
  final List<String> labels;
  final Function(int) onTap;

  const ConnectedPillBottomBar({
    super.key,
    required this.currentIndex,
    required this.icons,
    required this.labels,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final itemWidth = (width - 40) / icons.length;

    return SizedBox(
      height: 110,
      child: Stack(
        clipBehavior: Clip.none,
        children: [

          /// Bottom capsule
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: CustomPaint(
              painter: ConnectedPillPainter(
                currentIndex: currentIndex,
                itemCount: icons.length,
              ),
              child: SizedBox(
                height: 70,

                child: Row(
                  children: List.generate(
                    icons.length,
                        (index) {
                      final selected = currentIndex == index;

                      return Expanded(
                        child: GestureDetector(
                          onTap: () => onTap(index),
                          behavior: HitTestBehavior.translucent,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              SizedBox(
                                height: 26,
                                child: Icon(
                                  icons[index],
                                  color: selected
                                      ? Colors.transparent
                                      : Colors.white70,
                                  size: 24,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                labels[index],
                                style: TextStyle(
                                  color: selected
                                      ? Colors.transparent
                                      : Colors.white70,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          /// Moving active circle
          AnimatedPositioned(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,

            left: 20 + itemWidth * currentIndex + itemWidth / 2 - 32,

            top: 0,

            child: Column(
              children: [

                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xff4B45A0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(.25),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      )
                    ],
                  ),

                  child: Icon(
                    icons[currentIndex],
                    color: Colors.white,
                    size: 30,
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
class ConnectedPillPainter extends CustomPainter {
  final int currentIndex;
  final int itemCount;

  ConnectedPillPainter({
    required this.currentIndex,
    required this.itemCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xff312783)
      ..style = PaintingStyle.fill;

    const radius = 35.0;

    final itemWidth = size.width / itemCount;

    final centerX = itemWidth * currentIndex + itemWidth / 2;

    final path = Path();

    path.moveTo(radius, 0);

    // Left side
    path.lineTo(centerX - 40, 0);

    // Left curve to connector
    path.quadraticBezierTo(
      centerX - 20,
      0,
      centerX - 16,
      16,
    );

    // connector valley
    path.quadraticBezierTo(
      centerX,
      34,
      centerX + 16,
      16,
    );

    // right curve
    path.quadraticBezierTo(
      centerX + 20,
      0,
      centerX + 40,
      0,
    );

    // top right
    path.lineTo(size.width - radius, 0);

    path.quadraticBezierTo(
      size.width,
      0,
      size.width,
      radius,
    );

    path.lineTo(size.width, size.height - radius);

    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - radius,
      size.height,
    );

    path.lineTo(radius, size.height);

    path.quadraticBezierTo(
      0,
      size.height,
      0,
      size.height - radius,
    );

    path.lineTo(0, radius);

    path.quadraticBezierTo(
      0,
      0,
      radius,
      0,
    );

    path.close();

    canvas.drawShadow(path, Colors.black26, 10, true);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ConnectedPillPainter oldDelegate) {
    return oldDelegate.currentIndex != currentIndex;
  }
}*/