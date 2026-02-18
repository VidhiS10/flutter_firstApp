import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class ExplicitAnimationExample extends StatefulWidget {
  const ExplicitAnimationExample({super.key});

  @override
  State<ExplicitAnimationExample> createState() =>
      _ExplicitAnimationExampleState();
}

class _ExplicitAnimationExampleState extends State<ExplicitAnimationExample>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> fadeAnim;
  late Animation<double> scaleAnim;
  late Animation<double> rotateAnim;
  late Animation<Offset> slideAnim;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(controller);
    scaleAnim = Tween<double>(begin: 0.5, end: 1.2).animate(controller);
    rotateAnim = Tween<double>(begin: 0.0, end: 1.0).animate(controller);
    slideAnim =
        Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero)
            .animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void playAnimation() {
    controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("EXPLICIT ANIMATION DEMO"),
      floatingActionButton: FloatingActionButton(
        onPressed: playAnimation,
        child: const Icon(Icons.play_arrow),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 1️⃣ FadeTransition
            _title("FadeTransition"),
            FadeTransition(
              opacity: fadeAnim,
              child: const Text(
                "Fade Animation",
                style: TextStyle(fontSize: 20),
              ),
            ),

            const SizedBox(height: 30),

            /// 2️⃣ ScaleTransition
            _title("ScaleTransition"),
            ScaleTransition(
              scale: scaleAnim,
              child: const Icon(Icons.star, size: 60, color: Colors.orange),
            ),

            const SizedBox(height: 30),

            /// 3️⃣ RotationTransition
            _title("RotationTransition"),
            RotationTransition(
              turns: rotateAnim,
              child: const Icon(Icons.refresh, size: 60, color: Colors.blue),
            ),

            const SizedBox(height: 30),

            /// 4️⃣ SlideTransition
            _title("SlideTransition"),
            SlideTransition(
              position: slideAnim,
              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.green,
                child: const Text(
                  "Slide Animation",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// 5️⃣ AnimatedBuilder (Custom)
            _title("AnimatedBuilder (Custom Animation)"),
            AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1 + controller.value,
                  child: child,
                );
              },
              child: Container(
                height: 60,
                width: 120,
                alignment: Alignment.center,
                color: Colors.purple,
                child: const Text(
                  "AnimatedBuilder",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 40),
            const Text("Tap the Play button to start explicit animations"),
          ],
        ),
      ),
    );
  }

  /// Reusable title widget
  Widget _title(String text) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.all(8),
      child: Text(
        "$text :",
        style: const TextStyle(fontSize: 24),
      ),
    );
  }
}
