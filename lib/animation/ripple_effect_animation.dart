import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class RippleEffectAnimation extends StatefulWidget {
  const RippleEffectAnimation({super.key});

  @override
  State<RippleEffectAnimation> createState() => _RippleEffectAnimationState();
}

class _RippleEffectAnimationState extends State<RippleEffectAnimation> with SingleTickerProviderStateMixin {

  // late Animation animation;
  // late Animation colorAnimation;
  late AnimationController animationController;

  var listRadius=[100,200,300,400];

  @override
  void initState() {
    super.initState();

    animationController= AnimationController(vsync: this, duration: Duration(seconds:5), lowerBound: 0.5);
    // animation = Tween(begin: 100.0, end: 300.0).animate(animationController);
    // colorAnimation = ColorTween(begin: Colors.indigo, end: Colors.redAccent).animate(animationController);

    animationController.addListener((){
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
        child: Stack(
          alignment: Alignment.center,
          children: [
            myContainer(listRadius[0]),
            myContainer(listRadius[1]),
            myContainer(listRadius[2]),
            myContainer(listRadius[3]),
            Icon(Icons.call,size: 50,color: Colors.white,)
          ],
        ),
      ),
    );
  }

  Widget myContainer(radius){
    return Container(
      height: radius * animationController.value ,
      width: radius * animationController.value ,
      decoration: BoxDecoration(
          color: Colors.green.withOpacity(1.0 - animationController.value),
        borderRadius: BorderRadius.all(Radius.circular(300))
      ),
    );
  }
}
