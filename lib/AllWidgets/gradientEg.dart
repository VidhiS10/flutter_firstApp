import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class GradientExample extends StatefulWidget {
  const GradientExample({super.key});
  
  @override
  State<GradientExample> createState()=> _StateGradient();
}

class _StateGradient extends State<GradientExample>{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: customAppBar("Gradient Example"),
     body: SafeArea(
       child: Column(
         spacing: 10,
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Container(
             height: 100,
             width: 100,
             child: Text("Linear defualt"),
             decoration: BoxDecoration(
               gradient: LinearGradient(
                 colors: [
                   Color(0xffa18cd1),
                   Color(0xfffbc2eb)
                 ]
               )
             ),
           ),
           Container(
             height: 200,
             width: 200,
             alignment: Alignment.center,
             child: Text("Linear[0,1&1,0]"),
             decoration: BoxDecoration(
               gradient: LinearGradient(
                 begin: FractionalOffset(0.0, 1.0),
                 end: FractionalOffset(1.0, 0.0),
                 colors: [
                   Color(0xfff6d365),
                   Color(0xfffda085)
                 ]
               )
             ),
           ),
           Container(
             height: 200,
             width: 200,
             alignment: Alignment.center,
             child: Text("Radial"),
             decoration: BoxDecoration(
               gradient: RadialGradient(
                 colors: [
                   Color(0xff84fab0),
                   Color(0xff8fd3f4)
                 ]
               )
             ),
           ),Container(
             height: 200,
             width: 200,
             alignment: Alignment.center,
             child: Text("Radial"),
             decoration: BoxDecoration(
               gradient: RadialGradient(
                 center: Alignment.topRight,
                 stops: [0.5, 1.0],
                 colors: [
                   Color(0xff84fab0),
                   Color(0xff8fd3f4)
                 ]
               )
             ),
           ),
         ],
       ),
     ),
   );
  }
}