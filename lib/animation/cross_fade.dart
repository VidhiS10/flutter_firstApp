import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class CrossFade extends StatefulWidget {
  const CrossFade({super.key});

  @override
  State<CrossFade> createState() => _CrossFadeState();
}

class _CrossFadeState extends State<CrossFade> {
  var isFirst=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Cross Fade Animation"),
      body: Center(
        child: Column(
          spacing: 20,
          children: [
            AnimatedCrossFade(
              firstCurve: Curves.easeInBack,
              firstChild: Image.asset("assets/images/krishna.png", width: 300,),
              secondChild: Image.asset("assets/images/radha.png", width: 300,),
              crossFadeState: isFirst? CrossFadeState.showFirst: CrossFadeState.showSecond,
              duration: Duration(seconds: 5)
            ),
            ElevatedButton(onPressed: (){
              setState(() {
                if(isFirst){
                  isFirst=false;
                }else{
                  isFirst=true;
                }
              });
            }, child: Text("click")),
          ],
        ),
      ),
    );
  }
}
