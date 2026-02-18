import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class MediaQueryExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // MediaQuery object
    final mediaQuery = MediaQuery.of(context);

    // Screen size
    double screenWidth = mediaQuery.size.width;
    double screenHeight = mediaQuery.size.height;

    // Orientation
    bool isPortrait =
        mediaQuery.orientation == Orientation.portrait;

    // Keyboard detection
    bool isKeyboardOpen =
        mediaQuery.viewInsets.bottom > 0;

    // Dark / Light mode
    bool isDarkMode =
        mediaQuery.platformBrightness == Brightness.dark;

    return Scaffold(
      appBar: customAppBar("Media Query Example"),
      body: Padding(
        // Safe area padding
        padding: EdgeInsets.only(
          top: mediaQuery.padding.top,
          left: 16,
          right: 16,
        ),
        child: Column(
          spacing: 20,
          children: [
            Text("Routed your screen to see the how each container change", style: TextStyle(fontSize: 20),),
            Row(
              children: [
                //check on chrome 
                Container(
                  height: 200,
                  width: screenWidth*0.15,
                  color: Colors.red,
                ),Container(
                  height: 200,
                  width: screenWidth*0.12,
                  color: Colors.blueAccent,
                ),Container(
                  height: 200,
                  width: screenWidth*0.15,
                  color: Colors.black87,
                ),Container(
                  height: 200,
                  width: screenWidth*0.15,
                  color: Colors.purple,
                ),Container(
                  height: 200,
                  width: screenWidth*0.15,
                  color: Colors.brown,
                ),Container(
                  height: 200,
                  width: screenWidth*0.12,
                  color: Colors.greenAccent,
                ),
              ],
            ),
          ],
        ),
        /*Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Screen Width: $screenWidth',
            ),
            Text(
              'Screen Height: $screenHeight',
            ),
            SizedBox(height: 10),

            Text(
              'Orientation: ${isPortrait ? "Portrait" : "Landscape"}',
            ),
            SizedBox(height: 10),

            Text(
              'Theme Mode: ${isDarkMode ? "Dark" : "Light"}',
            ),
            SizedBox(height: 20),

            TextField(
              decoration: InputDecoration(
                hintText: 'Tap to open keyboard',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            if (isKeyboardOpen)
              Text(
                'Keyboard is Open',
                style: TextStyle(color: Colors.red),
              ),

            SizedBox(height: 20),

            Container(
              width: screenWidth * 0.6,
              height: 100,
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text(
                '60% Screen Width',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),*/
      ),
    );
  }
}
