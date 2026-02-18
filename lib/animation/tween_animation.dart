import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class TweenAnimation extends StatefulWidget {
  const TweenAnimation({super.key});

  @override
  State<TweenAnimation> createState() => _TweenAnimationState();
}

class _TweenAnimationState extends State<TweenAnimation> with SingleTickerProviderStateMixin {

  late Animation animation;
  late Animation colorAnimation;
  late AnimationController animationController;

  @override
  void initState() {
    super.initState();

    animationController= AnimationController(vsync: this, duration: Duration(seconds:10));
    animation = Tween(begin: 100.0, end: 300.0).animate(animationController);
    colorAnimation = ColorTween(begin: Colors.indigo, end: Colors.redAccent).animate(animationController);

    animationController.addListener((){
      print(animation.value);
      setState(() {

      });
    });

    animationController.forward();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Tween Animation Demo"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 50,
          children: [
            Container(
              height: animation.value ,
              width: animation.value,
              color: colorAnimation.value,
            ),

           Text("Once animation played bcoz \nit's in init state!", style: TextStyle(fontSize: 20),)
          ],
        ),
      ),
    );
  }
}
