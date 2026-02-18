import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class InkWell_widget extends StatefulWidget{

  const InkWell_widget({super.key});

  @override
  State<InkWell_widget> createState() => _StateInkWell();

}

class _StateInkWell extends State<InkWell_widget>{
  Widget build(BuildContext){
    return Scaffold(
      appBar: customAppBar("InkWell Widget"),
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Check the console!", style: TextStyle(fontSize: 28),),
            InkWell(
              onTap: (){print("Tap on container");},
              child: Container(
                width: 200,
                height:200,
                color: Colors.black12,
                child: Center(
                  child: InkWell(
                    child: Text("Tap"),
                    onTap: (){print("Tap on Text");},
                    onLongPress: (){print("long pressed on Text");},
                    onDoubleTap: (){print("Double pressed on Text!");},
                  ),
                ),
              ),
            ),
          ],
        )

      ),
    );
  }
}