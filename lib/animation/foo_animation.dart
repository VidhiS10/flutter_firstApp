import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class FooAnimation extends StatefulWidget {
  @override
  State<FooAnimation> createState() => _FooAnimationState();
}

class _FooAnimationState extends State<FooAnimation> {
  // const FooAnimation({super.key});
  var cWidth=200.0;
  var cHeight=200.0;
  var cColor=Colors.deepOrange;

  var flag=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Foo animation"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            AnimatedContainer(
              duration: Duration(seconds: 5),
              width: cWidth,
              height: cHeight,
              curve: Curves.bounceOut,
              decoration: BoxDecoration(
                color: cColor,
                borderRadius: BorderRadius.all(Radius.circular(500)),
              ),
            ),
            ElevatedButton(
              onPressed: (){
               setState(() {
                 if(flag){
                   cHeight=300.0;
                   cWidth=300.0;
                   cColor= Colors.purple;
                   flag=false;
                 }else{
                   cHeight=400.0;
                   cWidth=400.0;
                   cColor= Colors.green;
                   flag=true;
                 }
               });
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(),
                padding: EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 60
                )
              ),
              child: Text("Click to \nsee Animation",style: TextStyle(fontSize: 30),))
          ],
        ),
      ),
    );
  }
}
