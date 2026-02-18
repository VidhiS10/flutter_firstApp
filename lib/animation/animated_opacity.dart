import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class AnimatedOpacityDemo extends StatefulWidget {
  const AnimatedOpacityDemo({super.key});

  @override
  State<AnimatedOpacityDemo> createState() => _AnimatedOpacityState();
}

class _AnimatedOpacityState extends State<AnimatedOpacityDemo> {
  var cWidth=200.0;
  var cHeight=200.0;
  var cOpacity= 0.9;
  var flag=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Animated Opacity Demo"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            AnimatedOpacity(
              opacity: cOpacity,
              duration: Duration(seconds: 3),
              curve: Curves.bounceOut,
              child: Container(
                color: Colors.orange,
                height:cHeight,
                width: cWidth,
              ),
            ),
            ElevatedButton(onPressed: (){
              setState(() {
                if(flag){
                  cOpacity=0.9;
                  flag=false;
                }else{
                  cOpacity=0.1;
                  flag=true;
                }
              });
            }, child: Text("click"))
          ],
        ),
      ),
    );
  }
}
