import 'package:first_app/GetX/first_page_unnamed_routing.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecondPageUnnamedRouting extends StatefulWidget{
  const SecondPageUnnamedRouting({super.key});

  @override
  State<SecondPageUnnamedRouting> createState() => _StateSecondUnnamed();
}

class _StateSecondUnnamed extends State<SecondPageUnnamedRouting>{

  @override
  Widget build(BuildContext context) {
    var data = Get.arguments;
    return Scaffold(
      appBar: customAppBar("2nd Screen Un-named Routing"),
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.all(15),
              child: RichText(
                  textAlign: TextAlign.left,
                  text: TextSpan(
                    style: TextStyle(fontSize: 25, color: Colors.black),
                    children: [
                      TextSpan(text: '1. Get.back'),
                      TextSpan(text: '\n> Go Back to Previous Page', style:TextStyle(fontSize: 16,) ),
                      TextSpan(text: '\n> Pops the current page.', style:TextStyle(fontSize: 16,) ),
                    ],
                  )
              ),
            ),
            SizedBox(height: 5,),
            InkWell(
              child: Container(
                color: Colors.pink,
                height: 50,
                width: 200,
                alignment: Alignment.center,
                child: Text("Tap"),
              ),
              onTap: (){
                Get.back();
              },
            ),
            SizedBox(height: 20,),
            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.all(15),
              child: RichText(
                  textAlign: TextAlign.left,
                  text: TextSpan(
                    style: TextStyle(fontSize: 25, color: Colors.black),
                    children: [
                      TextSpan(text: '2.Get.off'),
                      TextSpan(text: '\n> Replace Current Page', style:TextStyle(fontSize: 16,)),
                      TextSpan(text: '\n> Removes current page and opens next page.', style:TextStyle(fontSize: 16,) ),
                    ],
                  )
              ),
            ),
            SizedBox(height: 5,),
            InkWell(
              child: Container(
                color: Colors.pink,
                height: 50,
                width: 200,
                alignment: Alignment.center,
                child: Text("Tap"),
              ),
              onTap: (){
                Get.off(FirstPageUnnamedRouting());
              },
            ),
            SizedBox(height: 20,),
            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.all(15),
              child: RichText(
                  textAlign: TextAlign.left,
                  text: TextSpan(
                    style: TextStyle(fontSize: 25, color: Colors.black),
                    children: [
                      TextSpan(text: '3.Get.back with argument'),
                    ],
                  )
              ),
            ),
            SizedBox(height: 5,),
            InkWell(
              child: Container(
                color: Colors.pink,
                height: 50,
                width: 200,
                alignment: Alignment.center,
                child: Text("Tap"),
              ),
              onTap: (){
                Get.back(result: "by going back with argument");
              },
            ),
            SizedBox(height: 20,),
            Container(
              width: 600,
              margin: EdgeInsets.all(20),
              height: 40,
              alignment: Alignment.center,
              color: Colors.pink.shade50,
              child: RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 18, color: Colors.black),
                  children: [
                    TextSpan(text: "Data"),
                    TextSpan(text: ":  "),
                    TextSpan(text: data ?? "no data receive"),
                  ]
                )
              )
            )
          ],
        ),
      ),
    );
  }

}