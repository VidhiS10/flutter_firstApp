import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class PageViewExample extends StatelessWidget {
  // const PageViewExample({super.key});

  final PageController _controller = PageController(
    initialPage: 0,
    viewportFraction: 1.0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Page View "),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: PageView(
          controller: _controller,
          scrollDirection: Axis.vertical,
          reverse: true,
          physics: BouncingScrollPhysics(),
          pageSnapping: false, //page scroll based on touch eg. gallery, image slider
          allowImplicitScrolling: false,
          onPageChanged: (index) {
            print("Current page: $index");
          },
          children: [
            Container(color: Colors.red),
            Container(color: Colors.green),
            Container(color: Colors.blue),
          ],
        ),
      ),
    );
  }
}
