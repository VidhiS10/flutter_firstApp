import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/ui_helper/util.dart';
import 'package:first_app/widgets/rounded_btn.dart';
import 'package:flutter/material.dart';

class WrapScreen extends StatefulWidget{
  @override
  State<WrapScreen> createState() => _StateWrap();

}

class _StateWrap extends State<WrapScreen> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: customAppBar("Wrap widget"),
     body:  Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           Container(
             width: 300,
             height: 50,
             child: RoundedButton(btnName: "Login")
           ),
           SizedBox(height: 10,),
           Container(
             width: 300,
             height: 50,
             child: RoundedButton(
               btnName: "Register",
               icon: Icon(Icons.app_registration),
               bgColor: Colors.deepOrange,
               txtStyle: TextStyle(
                 fontSize: 22,
                 color: Colors.white
               ),
               callback: (){
                 print("Clicked!!");
               },
             )
           ),
           SizedBox(height: 15),
           Text("Wrap Widget example", style: textStyle25Blue(),),
           SizedBox(height: 15),
           Wrap(
             spacing: 8,
             runSpacing: 8,
             alignment: WrapAlignment.center,
             children: List.generate(
               20,
               (index) => Container(
                 padding: EdgeInsets.all(10),
                 color: Colors.blueAccent,
                 child: Text(
                   'Item $index',
                   style: TextStyle(color: Colors.white),
                 ),
               ),
             ),
           )

         ],
       ),

   );
  }
}