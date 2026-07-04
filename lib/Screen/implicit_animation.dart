import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class ImplicitAnimationExample extends StatefulWidget {
  const ImplicitAnimationExample({super.key});

  @override
  State<ImplicitAnimationExample> createState() =>
      _ImplicitAnimationExampleState();
}

class _ImplicitAnimationExampleState extends State<ImplicitAnimationExample> {
  bool toggle = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("IMPLICIT ANIMATION DEMO"),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            toggle = !toggle;
          });
        },
        child: const Icon(Icons.play_arrow),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedContainer :", style: TextStyle(fontSize: 24),),
            ),

            /// 1️⃣ AnimatedContainer
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: toggle ? 200 : 100,
              height: 80,
              color: toggle ? Colors.blue : Colors.red,
              alignment: Alignment.center,
              child: const Text("AnimatedContainer",
                  style: TextStyle(color: Colors.white)),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedOpacity :", style: TextStyle(fontSize: 24),),
            ),
            /// 2️⃣ AnimatedOpacity
            AnimatedOpacity(
              opacity: toggle ? 1.0 : 0.3,
              duration: const Duration(milliseconds: 500),
              child: const Text(
                "AnimatedOpacity",
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedPadding :", style: TextStyle(fontSize: 24),),
            ),
            /// 3️⃣ AnimatedPadding
            AnimatedPadding(
              padding: EdgeInsets.all(toggle ? 30 : 5),
              duration: const Duration(milliseconds: 500),
              child: Container(
                color: Colors.green,
                height: 50,
                child: const Center(child: Text("AnimatedPadding")),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedAlign :", style: TextStyle(fontSize: 24),),
            ),
            /// 4️⃣ AnimatedAlign
            Container(
              height: 80,
              color: Colors.black12,
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 500),
                alignment: toggle
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: const FlutterLogo(size: 40),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedPositioned :", style: TextStyle(fontSize: 24),),
            ),
            /// 5️⃣ AnimatedPositioned
            SizedBox(
              height: 80,
              child: Stack(
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 500),
                    left: toggle ? 200 : 0,
                    top: 10,
                    child: Container(
                      width: 40,
                      height: 40,
                      color: Colors.purple,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedSwitcher :", style: TextStyle(fontSize: 24),),
            ),
            /// 6️⃣ AnimatedSwitcher
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: toggle
                  ? const Icon(Icons.favorite,
                  key: ValueKey(1), color: Color(0xffff0000), size: 40)
                  : const Icon(Icons.favorite_border,
                  key: ValueKey(2), size: 40),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedCrossFade :", style: TextStyle(fontSize: 24),),
            ),
            /// 7️⃣ AnimatedCrossFade
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 500),
              firstChild: const Text("Hello"),
              secondChild: const Text(
                "Welcome!",
                style: TextStyle(fontSize: 22),
              ),
              crossFadeState: toggle
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedDefaultTextStyle :", style: TextStyle(fontSize: 24),),
            ),
            /// 8️⃣ AnimatedDefaultTextStyle
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 500),
              style: TextStyle(
                fontSize: toggle ? 28 : 16,
                color: toggle ? Colors.blue : Colors.black,
                fontWeight: FontWeight.bold,
              ),
              child: const Text("AnimatedDefaultTextStyle"),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedPhysicalModel :", style: TextStyle(fontSize: 24),),
            ),
            /// 9️⃣ AnimatedPhysicalModel
            AnimatedPhysicalModel(
              duration: const Duration(milliseconds: 500),
              elevation: toggle ? 10 : 0,
              color: Colors.white,
              shadowColor: Colors.black,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(12),
              child: const SizedBox(
                height: 60,
                width: 120,
                child: Center(child: Text("PhysicalModel")),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(height:10 ,),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Text("AnimatedSize :", style: TextStyle(fontSize: 24),),
            ),
            /// 🔟 AnimatedSize
            AnimatedSize(
              duration: const Duration(milliseconds: 500),
              child: Container(
                height: toggle ? 120 : 60,
                width: 120,
                color: Colors.orange,
                child: const Center(child: Text("AnimatedSize")),
              ),
            ),

            const SizedBox(height: 40),
            const Text("Tap the Play to animate everything"),
          ],
        ),
      ),
    );
  }
}
