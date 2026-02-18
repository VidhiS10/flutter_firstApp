import 'package:first_app/GetX/second_page_unname_routing.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FirstPageNamedRouting extends StatefulWidget{
  const FirstPageNamedRouting({super.key});

  @override
  State<FirstPageNamedRouting> createState() => _StateFirstNamed();
}

class _StateFirstNamed extends State<FirstPageNamedRouting>{


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("1st Page Named Routing"),
      body: Center(
        child: Column(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.all(15),
              child: RichText(
                  textAlign: TextAlign.left,
                  text: TextSpan(
                    style: TextStyle(fontSize: 25, color: Colors.black),
                    children: [
                      TextSpan(text: '1.Get.toNamed'),
                      TextSpan(text: '\n> Basic Navigation', style:TextStyle(fontSize: 16,)),
                      TextSpan(text: '\n> Pushes a new page onto the stack.', style:TextStyle(fontSize: 16,) ),
                    ],
                  )
              ),
            ),
            SizedBox(height: 5,),
            InkWell(
              child: Container(
                height: 50,
                width: 200,
                color: Colors.indigo,
                alignment: Alignment.center,
                child: Text("Tap"),
              ),

              onTap: (){
                Get.toNamed("second");
              },
            ),
            SizedBox(height: 20,),
          ],
        ),
      )
    );
  }

}